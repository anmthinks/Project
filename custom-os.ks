# custom-os.ks
# Include the default Fedora Workstation configuration
%include /usr/share/spin-kickstarts/fedora-live-workstation.ks

# Custom configurations
%post
# Add a custom release file
echo "Custom Fedora OS Build" > /etc/custom-os-release
%end
