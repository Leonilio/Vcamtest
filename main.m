#import <UIKit/UIKit.h>
#import <AVKit/AVKit.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
@interface TestController : UIViewController <UIDocumentPickerDelegate>
@property(nonatomic,strong) AVPlayerViewController *player;
@property(nonatomic,strong) NSURL *file;
@end
@implementation TestController
- (void)viewDidLoad {
 [super viewDidLoad]; self.view.backgroundColor=UIColor.systemBackgroundColor;
 UIButton *button=[UIButton buttonWithType:UIButtonTypeSystem];
 [button setTitle:@"Selecionar vídeo de teste" forState:UIControlStateNormal];
 [button addTarget:self action:@selector(selectVideo) forControlEvents:UIControlEventTouchUpInside];
 UILabel *label=[UILabel new]; label.text=@"VCam — reprodução de arquivo (teste local)"; label.numberOfLines=0; label.textAlignment=NSTextAlignmentCenter;
 UIStackView *stack=[[UIStackView alloc] initWithArrangedSubviews:@[label,button]]; stack.axis=UILayoutConstraintAxisVertical; stack.spacing=24; stack.translatesAutoresizingMaskIntoConstraints=NO; [self.view addSubview:stack];
 [NSLayoutConstraint activateConstraints:@[[stack.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],[stack.leadingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.leadingAnchor constant:24],[stack.trailingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.trailingAnchor constant:-24]]];
}
- (void)selectVideo { UIDocumentPickerViewController *picker=[[UIDocumentPickerViewController alloc] initForOpeningContentTypes:@[UTTypeMovie] asCopy:YES]; picker.delegate=self; [self presentViewController:picker animated:YES completion:nil]; }
- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls { if(!urls.firstObject)return; self.file=urls.firstObject; self.player=[AVPlayerViewController new]; self.player.player=[AVPlayer playerWithURL:self.file]; [self presentViewController:self.player animated:YES completion:^{[self.player.player play];}]; }
@end
@interface SceneDelegate : UIResponder <UIWindowSceneDelegate>
@property(nonatomic,strong) UIWindow *window;
@end
@implementation SceneDelegate
- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)options { if(![scene isKindOfClass:UIWindowScene.class])return; self.window=[[UIWindow alloc] initWithWindowScene:(UIWindowScene *)scene]; self.window.rootViewController=[TestController new]; [self.window makeKeyAndVisible]; NSLog(@"VCamTeste: scene initialized"); }
@end
@interface AppDelegate : UIResponder <UIApplicationDelegate> @end
@implementation AppDelegate @end
int main(int argc,char **argv){ @autoreleasepool {return UIApplicationMain(argc,argv,nil,NSStringFromClass(AppDelegate.class));} }
