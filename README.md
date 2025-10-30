A Docker image based on Alpine Linux with Tomcat 11.0.13 and pre-configured manager applications access.

# Pull the image
docker pull ferhatchibane/tomcat

# Run the container
docker run -d -p 8080:8080 --name tomcat11 ferhatchibane/tomcat

# Access Tomcat
Tomcat Home: http://localhost:8080

Manager App: http://localhost:8080/manager/html

Host Manager: http://localhost:8080/host-manager/html

# Pre-configured Users
The image comes with these users already configured:

Username    	Password	    Roles	Access
sabir         sabir         manager-gui, manager-script, manager-jmx, manager-status	Full manager access
bouhdache	    bouhdache    	manager-gui	Web interface only
izimar	      izimar      	manager-script	Script access only

#You can create new users based on the created ones

# Version
The last version is 11.0.13. if there are any new version, just modify:

TOMCAT_MAJOR_VERSION=11
TOMCAT_VERSION=11.0.13


Customizing Users
To add your own users, you have several options:
