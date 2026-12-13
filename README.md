## Hallee Husie Dumlan ##

## 2024-1000486 ##

## INF241 ##

Laboratory 0: Discussion

In this activity, I learned how to set up Flutter and build my first mobile app using Visual Studio Code. At first, I ran into a few hurdles with creating the project, choosing the right settings, and getting an emulator running. I realized that for Flutter to work, the SDK and system dependencies have to be configured just right. To fix these issues, I used VS Code's tools and terminal commands like flutter doctor to check for missing settings and flutter pub get to load the necessary packages. Once everything was set up, I customized the default app to display my name, Hallee, on the screen and got it running successfully. This activity gave me a much better grasp of how Flutter works and showed me how important it is to check your setup before writing code.

Laboratory Lab Activity 1: discussion

In this activity, I learned how to build and enhance a social media newsfeed interface on Flutter using custom widgets and responsive design tools. At first, I ran into a few hurdles with rendering local image assets, structuring clean layouts, and managing my Git branches properly when pushing updates to GitHub. I realized that for assets and custom components to work seamlessly, the file paths in the code must match the exact asset declarations in pubspec.yaml and repository branches must be synced carefully. To fix these issues, I used flutter_screenutil for responsive sizing, updated NewsFeedCard to support dynamic media, user avatars, and widget-based interaction buttons, and ran terminal commands like flutter pub get and git push to update my repository. Once everything was configured, the newsfeed screen displayed posts, images, and action bars cleanly on the emulator. This activity gave me a much better grasp of modular UI development in Flutter and showed me the importance of organizing assets and version control workflows properly.

Laboratory Lab Activity 2: discussion

In this activity, I learned to build a responsive social media newsfeed and notification interface in Flutter using custom widgets and flutter_screenutil. Along the way, I worked through challenges with asset paths in pubspec.yaml, Git branch management, and difficult yellow-stripe pixel overflow errors below the notification layout. By properly constraining widgets, syncing my repository, and modularizing UI components like NewsFeedCard, the app ultimately rendered posts, images, and notifications cleanly on the emulator.

Laboratory Lab Activity 3: discussion

In this activity, I learned to build a profile screen and a notification list in Flutter using TabBar, GridView, and custom widgets like CustomInformation, together with flutter_screenutil for responsive sizing. Along the way, I worked through challenges with a black emulator screen caused by the Impeller rendering backend, "Unable to load asset" errors from wrong file paths and a stale build, and images that failed to load because I used a Bing search link instead of a direct image URL. By declaring assets properly in pubspec.yaml, doing a full restart instead of relying on hot reload, and mixing Image.asset, Image.network, and NetworkImage with profile photo URLs, the app ultimately displayed the profile header, the Posts, About, and Photos tabs, and the notification list with avatars cleanly on the emulator.

Laboratory Lab Activity 4: discussion

In this activity, I learned the difference between using named routes and navigation through MaterialApp in Flutter. I learned that named routes use predefined route names in the MaterialApp to navigate between screens, while navigation using MaterialPageRoute allows me to directly open another screen using Navigator.push. I also learned about named and default constructors, where a default constructor uses positional parameters while a named constructor uses parameter names to make the code easier to understand. Additionally, I practiced passing values between screens through constructors, allowing information such as names and other data to be displayed on the next screen. Through this activity, I gained a better understanding of Flutter navigation, constructors, and how to transfer data between different screens in an application.
