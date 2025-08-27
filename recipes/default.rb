# Enable and configure ufw firewall

# Install ufw package
package 'ufw' do
  action :install
end

# Set default policies
execute 'ufw default deny incoming' do
  command 'ufw default deny incoming'
  not_if 'ufw status | grep "Default: deny (incoming)"'
end

execute 'ufw default allow outgoing' do
  command 'ufw default allow outgoing'
  not_if 'ufw status | grep "Default: allow (outgoing)"'
end

# Allow SSH (port 22)
execute 'ufw allow ssh' do
  command 'ufw allow 22/tcp'
  not_if 'ufw status | grep "22/tcp.*ALLOW"'
end

# Allow HTTP (port 80)
execute 'ufw allow http' do
  command 'ufw allow 80/tcp'
  not_if 'ufw status | grep "80/tcp.*ALLOW"'
end

# Allow HTTPS (port 443)
execute 'ufw allow https' do
  command 'ufw allow 443/tcp'
  not_if 'ufw status | grep "443/tcp.*ALLOW"'
end

# Enable ufw (force yes)
execute 'enable ufw' do
  command 'ufw --force enable'
  not_if 'ufw status | grep "Status: active"'
end
#
# Cookbook:: configure_firewall
# Recipe:: default
#
# Copyright:: 2025, The Authors, All Rights Reserved.
