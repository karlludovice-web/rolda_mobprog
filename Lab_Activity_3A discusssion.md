# Lab Activity 3A Discussion

I integrated the widgets into other screens by importing each widget file and then using the widget where it was needed. For example, I used the `NewsfeedCard` widget in the newsfeed and profile screens. I passed information such as the user's name, post text, date, likes, and image paths into each card.

I also used the `NotificationWidget` in the notifications screen to show each notification in a scrollable list. The profile screen uses reusable widgets such as `CustomButton` for the Follow and Message buttons. Reusing widgets helped me keep the screens consistent and made it easier to add more posts and notifications.

## Challenges and How I Addressed Them

One challenge was using the correct widget names, imports, and parameters. Some names in the profile screen did not match the widgets in the project. I checked the widget files and updated the screen to use the correct widgets and values.

Another challenge was connecting the right images to the right posts. I added image path options to the post card and checked that each path matched the image file name and letter case. I also learned that Flutter needs the images included in its asset bundle, and the app may need a full restart after adding new image files.

I also had long text and widgets sharing limited screen space. I used layout widgets such as `Expanded` and scrollable lists so the content could fit and move on smaller screens.
