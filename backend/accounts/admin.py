from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from django.db import transaction
from .firebase import set_firebase_user_disabled
from .models import City, RoommateProfile, User


@admin.register(User)
class CustomUserAdmin(UserAdmin):
    ordering = ['email']
    list_display = [
        'email', 'first_name', 'last_name',
        'institution', 'city', 'is_verified', 'is_active', 'is_staff',
    ]
    list_filter = ['is_active', 'is_verified', 'is_staff', 'is_superuser']
    search_fields = ['email', 'first_name', 'last_name']
    fieldsets = (
        (None, {'fields': ('email', 'password')}),
        ('Personal info', {
            'fields': ('first_name', 'last_name', 'phone',
                       'profile_picture', 'bio')
        }),
        ('Background', {
            'fields': ('institution', 'occupation', 'city')
        }),
        ('Verification', {
            'fields': ('is_verified',),
            'description': 'Check this box to verify the user. '
                           'Users cannot change this themselves.'
        }),
        ('Notifications', {
            'fields': ('push_enabled', 'notify_requests', 'notify_messages')
        }),
        ('Firebase', {
            'fields': ('firebase_uid',),
            'description': 'Firebase account linked to this user. Empty it to unlink '
                           '(e.g. the Firebase user was deleted and created again).'
        }),
        ('Permissions', {
            'fields': ('is_active', 'is_staff', 'is_superuser',
                       'groups', 'user_permissions')
        }),
        ('Important dates', {'fields': ('last_login', 'date_joined')}),
    )
    add_fieldsets = (
        (None, {
            'classes': ('wide',),
            'fields': ('email', 'first_name', 'last_name',
                       'usable_password', 'password1', 'password2'),
        }),
    )
    actions = ['mark_verified', 'mark_unverified', 'suspend_users', 'reactivate_users']

    @admin.action(description='✅ Mark selected users as verified')
    def mark_verified(self, request, queryset):
        updated = queryset.update(is_verified=True)
        self.message_user(request, f'{updated} user(s) marked as verified.')

    @admin.action(description='❌ Mark selected users as unverified')
    def mark_unverified(self, request, queryset):
        updated = queryset.update(is_verified=False)
        self.message_user(request, f'{updated} user(s) marked as unverified.')

    @admin.action(description='⛔ Suspend selected users')
    def suspend_users(self, request, queryset):
        # Can't log in anymore (JWT and Firebase), their tokens stop working, their listings
        # leave the search and they leave the matching. Nothing is deleted.
        users = list(queryset.exclude(pk=request.user.pk).filter(is_active=True))
        queryset.filter(pk__in=[user.pk for user in users]).update(is_active=False, fcm_token='')
        self._sync_firebase(users, disabled=True)
        self.message_user(request, f'{len(users)} user(s) suspended.')

    @admin.action(description='♻️ Reactivate selected users')
    def reactivate_users(self, request, queryset):
        users = list(queryset.filter(is_active=False))
        queryset.filter(pk__in=[user.pk for user in users]).update(is_active=True)
        self._sync_firebase(users, disabled=False)
        self.message_user(request, f'{len(users)} user(s) reactivated.')

    def _sync_firebase(self, users, disabled):
        uids = [user.firebase_uid for user in users if user.firebase_uid]
        transaction.on_commit(lambda: [set_firebase_user_disabled(uid, disabled) for uid in uids])


admin.site.register(City)
admin.site.register(RoommateProfile)
