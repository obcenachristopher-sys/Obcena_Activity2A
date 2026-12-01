# obcena_mobprog

## Lab Activity 2: discussion

For this activity, I enhanced the app by branding it as **Facebook** and updating the color scheme in `constants.dart` to match my own palette. I implemented 10 dynamic posts using `ListView.builder` and 20 notifications using `ListView.separated` with activity-specific icons, adding varying like counts, post dates, and conditional image rendering so text-only posts don't leave empty gaps. I also expanded the `BottomNavigationBar` with extra tabs and set up the `AppBar` title to update dynamically based on the active tab. Finally, I separated the post image and user avatar because they serve different purposes and require different layouts—the user avatar is a small circular profile icon with a default fallback, while the post image is a full-width attachment that needs to keep its aspect ratio without getting cropped, allowing me to manage each one independently.
