#!/bin/bash
echo "Content-Type: text/plain"
echo ""
echo "=== All Env ==="
env
echo
echo "=== All OIDC claims ==="
env | grep '^OIDC_CLAIM' | sort
echo ""
echo "=== realm_access specifically ==="
echo "$OIDC_CLAIM_realm_access"
