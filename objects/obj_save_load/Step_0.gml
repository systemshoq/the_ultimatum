/*
if (keyboard_check_pressed(ord("1"))) {scr_save_game();}
if (keyboard_check_pressed(ord("0"))) {isLoadingGame = true; scr_load_game();}

// when this var is false, it signifies beginning of new chapter
if (!currentChapterTrackingHasBeenSetup) {
	isSettingUpChapter = true;	
	currentChapterTrackingHasBeenSetup = true;
}

if (isSettingUpChapter) {
	scr_init_chapter_prog_tracking(global.story_progress);
}

if (chapterHasBeenInitialized) {
	if (global.currentChapterProgress_struct.currentNeedsMet == global.currentChapterProgress_struct.numberOfNeeds) {
		global.story_progress = global.listOfChapters[++currentChapterIndex];
		currentChapterTrackingHasBeenSetup = false;
		chapterHasBeenInitialized = false;
	}
}
