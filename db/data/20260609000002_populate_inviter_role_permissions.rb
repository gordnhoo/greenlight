# BigBlueButton open source conferencing system - http://www.bigbluebutton.org/.
#
# Copyright (c) 2022 BigBlueButton Inc. and by respective authors (see below).
#
# This program is free software; you can redistribute it and/or modify it under the
# terms of the GNU Lesser General Public License as published by the Free Software
# Foundation; either version 3.0 of the License, or (at your option) any later
# version.
#
# Greenlight is distributed in the hope that it will be useful, but WITHOUT ANY
# WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A
# PARTICULAR PURPOSE. See the GNU Lesser General Public License for more details.
#
# You should have received a copy of the GNU Lesser General Public License along
# with Greenlight; if not, see <http://www.gnu.org/licenses/>.

# frozen_string_literal: true

class PopulateInviterRolePermissions < ActiveRecord::Migration[7.0]
  def up
    inviter = Role.find_by(name: 'Inviter', provider: 'greenlight')
    return unless inviter

    create_room = Permission.find_by(name: 'CreateRoom')
    manage_users = Permission.find_by(name: 'ManageUsers')
    manage_rooms = Permission.find_by(name: 'ManageRooms')
    manage_recordings = Permission.find_by(name: 'ManageRecordings')
    manage_site_settings = Permission.find_by(name: 'ManageSiteSettings')
    manage_roles = Permission.find_by(name: 'ManageRoles')
    manage_invitations = Permission.find_by(name: 'ManageInvitations')
    shared_list = Permission.find_by(name: 'SharedList')
    can_record = Permission.find_by(name: 'CanRecord')

    RolePermission.create! [
      { role: inviter, permission: create_room, value: 'true' },
      { role: inviter, permission: manage_users, value: 'false' },
      { role: inviter, permission: manage_rooms, value: 'false' },
      { role: inviter, permission: manage_recordings, value: 'false' },
      { role: inviter, permission: manage_site_settings, value: 'false' },
      { role: inviter, permission: manage_roles, value: 'false' },
      { role: inviter, permission: manage_invitations, value: 'true' },
      { role: inviter, permission: shared_list, value: 'true' },
      { role: inviter, permission: can_record, value: 'true' }
    ]
  end

  def down
    inviter = Role.find_by(name: 'Inviter', provider: 'greenlight')
    return unless inviter

    RolePermission.where(role: inviter).destroy_all
  end
end
