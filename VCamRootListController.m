#import "VCamRootListController.h"
#import <Preferences/PSSpecifier.h>
#import <UIKit/UIKit.h>
#import <MobileCoreServices/MobileCoreServices.h>
static NSString * const kPrefs = @"/var/mobile/Library/Preferences/com.vcampro.tweak.plist";
@implementation VCamRootListController
- (NSDictionary *)prefs { return [NSDictionary dictionaryWithContentsOfFile:kPrefs] ?: @{}; }
- (NSArray *)specifiers {
 if (!_specifiers) {
  NSMutableArray *a=[NSMutableArray new];
  [a addObject:[PSSpecifier groupSpecifierWithName:@"VCamPro 1.0 (Development)"]];
  PSSpecifier *e=[PSSpecifier preferenceSpecifierNamed:@"Enable VCam" target:self set:@selector(setPreferenceValue:specifier:) get:@selector(readPreferenceValue:) detail:nil cell:PSSwitchCell edit:nil];
  e.properties[@"key"]=@"Enabled"; e.properties[@"default"]=@NO; [a addObject:e];
  [a addObject:[PSSpecifier groupSpecifierWithName:@"Media selection"]];
  PSSpecifier *i=[PSSpecifier preferenceSpecifierNamed:@"Choose image" target:self set:nil get:nil detail:nil cell:PSButtonCell edit:nil]; i.properties[@"action"]=@"image"; [a addObject:i];
  PSSpecifier *v=[PSSpecifier preferenceSpecifierNamed:@"Choose video (loop)" target:self set:nil get:nil detail:nil cell:PSButtonCell edit:nil]; v.properties[@"action"]=@"video"; [a addObject:v];
  [a addObject:[PSSpecifier groupSpecifierWithName:@"App targeting"]];
  PSSpecifier *b=[PSSpecifier preferenceSpecifierNamed:@"Bundle IDs (comma-separated; blank = all)" target:self set:@selector(setPreferenceValue:specifier:) get:@selector(readPreferenceValue:) detail:nil cell:PSEditTextCell edit:nil]; b.properties[@"key"]=@"BundleIDs"; b.properties[@"default"]=@""; [a addObject:b];
  PSSpecifier *g=[PSSpecifier groupSpecifierWithName:@"Development status"]; g.properties[@"footerText"]=@"Camera sample-buffer and still-photo replacement are not implemented in this development build. The picker stores a Photos URL reference; it does not yet import media for use by target apps."; [a addObject:g];
  _specifiers=a;
 } return _specifiers;
}
- (id)readPreferenceValue:(PSSpecifier *)s { return [self prefs][s.properties[@"key"]] ?: s.properties[@"default"]; }
- (void)setPreferenceValue:(id)v specifier:(PSSpecifier *)s { NSMutableDictionary *d=[[self prefs] mutableCopy]; d[s.properties[@"key"]]=v; [d writeToFile:kPrefs atomically:YES]; }
- (void)tableView:(UITableView *)t didSelectRowAtIndexPath:(NSIndexPath *)p {
 PSSpecifier *s=[self specifierAtIndex:[self indexForIndexPath:p]];
 NSString *act=s.properties[@"action"];
 if ([act isEqual:@"image"] || [act isEqual:@"video"]) {
  UIImagePickerController *picker=[UIImagePickerController new]; picker.delegate=self; picker.sourceType=UIImagePickerControllerSourceTypePhotoLibrary;
  picker.mediaTypes=@[([act isEqual:@"video"] ? (NSString *)kUTTypeMovie : (NSString *)kUTTypeImage)];
  [self presentViewController:picker animated:YES completion:nil];
 }
 [super tableView:t didSelectRowAtIndexPath:p];
}
- (void)imagePickerController:(UIImagePickerController *)p didFinishPickingMediaWithInfo:(NSDictionary *)info {
 NSURL *u=info[UIImagePickerControllerImageURL] ?: info[UIImagePickerControllerMediaURL];
 if (u) { NSMutableDictionary *d=[[self prefs] mutableCopy]; d[@"MediaURL"]=u.absoluteString; d[@"MediaType"]=[info[UIImagePickerControllerMediaType] containsString:@"movie"]?@"video":@"image"; [d writeToFile:kPrefs atomically:YES]; }
 [p dismissViewControllerAnimated:YES completion:nil];
}
- (void)imagePickerControllerDidCancel:(UIImagePickerController *)p { [p dismissViewControllerAnimated:YES completion:nil]; }
@end
