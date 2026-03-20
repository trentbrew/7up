# Authentication Commands
login:
    sprite login

logout:
    sprite logout

org-auth:
    sprite org auth

org-list:
    sprite org list

org-logout:
    sprite org logout

org-keyring-disable:
    sprite org keyring disable

org-keyring-enable:
    sprite org keyring enable

# Sprite Management
create name="":
    sprite create {{name}}

use name="":
    sprite use {{name}}

list:
    sprite list

ls:
    sprite ls

destroy name="":
    sprite destroy {{name}}

# Command Execution
exec cmd:
    sprite exec -s sandbox {{cmd}}

x cmd:
    sprite x -s sandbox {{cmd}}

console:
    sprite console -s sandbox

c:
    sprite c -s sandbox

# Checkpoints
checkpoint-create comment="":
    sprite checkpoint create -s sandbox {{comment}}

checkpoint-list:
    sprite checkpoint list -s sandbox

checkpoint-ls:
    sprite checkpoint ls -s sandbox

checkpoint-info version:
    sprite checkpoint info -s sandbox {{version}}

checkpoint-delete version:
    sprite checkpoint delete -s sandbox {{version}}

checkpoint-rm version:
    sprite checkpoint rm -s sandbox {{version}}

restore version:
    sprite restore -s sandbox {{version}}

# Networking
proxy ports:
    sprite proxy -s sandbox {{ports}}

url:
    sprite url -s sandbox

url-update auth="":
    sprite url update -s sandbox {{auth}}

# Utility Commands
api path:
    sprite api -s sandbox {{path}}

upgrade:
    sprite upgrade
