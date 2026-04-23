 
# 📝 User Onboarding - Complete Guide

## CLI Method (sacli)

### Step 1: SSH to Server

ssh admin@vpn.company.com
sudo su -
Step 2: Create User

adduser john.doe
sacli --user john.doe --key "type" --value "user_connect" UserPropPut
Step 3: Generate Token

# 24 hours, 1 use (default)
sacli --user john.doe AddProfileToken

# 48 hours, 2 uses (recommended)
sacli --user john.doe --token_expire="2880" --token_usage_count="2" AddProfileToken
Web UI Method
Go to https://vpn.company.com:943/admin

User Management → User Permissions

Add New User → Enter username → Save

Click username → Connection Profiles → New Token URL

Set expiry → Generate → Copy URL

Token Parameters
Parameter	Value	Description
--token_expire="1440"	24 hours	Default
--token_expire="2880"	48 hours	Recommended
--token_usage_count="1"	Single use	Most secure
--token_usage_count="2"	Two uses	Laptop + phon
