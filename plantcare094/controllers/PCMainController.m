//
//  PCMainController.m
//  plantcare094
//
//  Created by 111 on 2025/11/8.
//

#import "PCMainController.h"
#import "PCTipsTableHeader.h"
#import "PCTipsTableCell.h"
#import "PCHomeCollectionCell.h"
#import "PCAboutViewController.h"
#import "PCHomeCollectionCell.h"
#import "PCAddMaintenanceLogView.h"
#import "PCAlertView.h"

@interface PCMainController () <UITableViewDelegate, UITableViewDataSource, UICollectionViewDelegate, UICollectionViewDataSource>

@property (nonatomic, strong) UIButton *btnMaintenanceLog;
@property (nonatomic, strong) UIButton *btnMaterialList;
@property (nonatomic, strong) UILabel *lbIndicator;
@property (nonatomic, strong) UIImageView *imgContentBg;

@property (nonatomic, strong) UITableView *listTable;
@property (nonatomic, strong) UITableView *logTable;
@property (nonatomic, strong) UIView *logView;
@property (nonatomic, strong) UIView *tipsView;

@property (nonatomic, strong) NSMutableArray *tipsArray;

@property (nonatomic, strong) UITextField *searchTextField;
@property (nonatomic, assign) BOOL isSearching;
@property (nonatomic, strong) NSMutableArray *searchArray;
@property (nonatomic, strong) NSMutableArray *dataArray;
@property (nonatomic, strong) UICollectionView *collectView;

@property (nonatomic, strong) UIView *vNodata;

@end

@implementation PCMainController

- (NSMutableArray *)searchArray {
    if (_searchArray == nil) {
        _searchArray = [NSMutableArray array];
    }
    
    return _searchArray;
}

- (NSMutableArray *)dataArray {
    if (_dataArray == nil) {
        _dataArray = [NSMutableArray array];
    }
    
    return _dataArray;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.view.backgroundColor = [PCTool PCGetColor:@"#E9FFF3"];
    self.navigationController.navigationBar.hidden = YES;
    
    UIImageView *imgNavBg = [UIImageView new];
    imgNavBg.image = [UIImage imageNamed:@"nav_bg"];
    [self.view addSubview:imgNavBg];
    
    [imgNavBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo(0);
    }];
    
    UILabel *lbCenterTitle = [UILabel new];
    lbCenterTitle.text = @"PlantCare+";
    lbCenterTitle.textColor = [UIColor blackColor];
    lbCenterTitle.font = [UIFont boldSystemFontOfSize:22];
    [self.view addSubview:lbCenterTitle];
    
    CGFloat navTopMargin = [UIApplication sharedApplication].statusBarFrame.size.height;
    CGFloat navHeight = 44;
    [lbCenterTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.mas_equalTo(navTopMargin);
        make.height.mas_equalTo(navHeight);
    }];
    
    UIButton *btnRight = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnRight setImage:[UIImage imageNamed:@"nav_setting"] forState:UIControlStateNormal];
    [self.view addSubview:btnRight];
    
    [btnRight addTarget:self action:@selector(actionSettings:) forControlEvents:UIControlEventTouchUpInside];
    
    [btnRight mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-10);
        make.centerY.equalTo(lbCenterTitle);
        make.width.height.mas_equalTo(navHeight);
    }];
    
    UIImageView *imgHeader = [UIImageView new];
    imgHeader.image = [UIImage imageNamed:@"home_header"];
    [self.view addSubview:imgHeader];
    
    [imgHeader mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.top.equalTo(lbCenterTitle.mas_bottom).offset(25);
        make.height.mas_equalTo(146);
    }];
    
    UILabel *lbIndicator = [UILabel new];
    lbIndicator.backgroundColor = [PCTool PCGetColor:@"#01E168"];
    [self.view addSubview:lbIndicator];
    
    UIButton *btnMaintenanceLog = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnMaintenanceLog setTitle:@"Maintenance Log" forState:UIControlStateNormal];
    btnMaintenanceLog.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    [btnMaintenanceLog setTitleColor:[UIColor blackColor] forState:UIControlStateSelected];
    [btnMaintenanceLog setTitleColor:[PCTool PCGetColor:@"#96A0AA"] forState:UIControlStateNormal];
    [self.view addSubview:btnMaintenanceLog];
    btnMaintenanceLog.selected = YES;
    
    UIButton *btnMaterialList = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnMaterialList setTitle:@"Material List" forState:UIControlStateNormal];
    btnMaterialList.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    [btnMaterialList setTitleColor:[UIColor blackColor] forState:UIControlStateSelected];
    [btnMaterialList setTitleColor:[PCTool PCGetColor:@"#96A0AA"] forState:UIControlStateNormal];
    [self.view addSubview:btnMaterialList];
    
    [btnMaintenanceLog mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(20);
        make.top.equalTo(imgHeader.mas_bottom).offset(10);
        make.height.mas_equalTo(30);
    }];
    
    [btnMaterialList mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(50);
        make.centerY.equalTo(btnMaintenanceLog);
    }];
    
    [lbIndicator mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(btnMaintenanceLog);
        make.bottom.equalTo(btnMaintenanceLog);
        make.height.mas_equalTo(2);
        make.width.mas_equalTo(30);
    }];
    
//    btnMaintenanceLog.backgroundColor = [UIColor redColor];
    UIView *contentview = [UIView new];
    contentview.clipsToBounds = YES;
    contentview.layer.cornerRadius = 15;
    contentview.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    [self.view addSubview:contentview];
    
    [contentview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.equalTo(btnMaintenanceLog.mas_bottom).offset(-10);
        make.bottom.mas_equalTo(0);
    }];
    
    UIImageView *imgContentBg = [UIImageView new];
    imgContentBg.image = [UIImage imageNamed:@"home_content_bg1"];
    [contentview addSubview:imgContentBg];
    
    [imgContentBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.left.right.mas_equalTo(0);
    }];
    
    UIView *logView = [UIView new];
    logView.backgroundColor = [UIColor whiteColor];
    [contentview addSubview:logView];
    
    UIView *tipsView = [UIView new];
    tipsView.backgroundColor = [UIColor whiteColor];
    [contentview addSubview:tipsView];
    
    logView.hidden = YES;
    [logView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo(45);
        make.bottom.mas_equalTo(0);
    }];
//    tipsView.backgroundColor = [UIColor redColor];
    [tipsView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo(45);
        make.bottom.mas_equalTo(0);
    }];
    
    _btnMaintenanceLog = btnMaintenanceLog;
    _btnMaterialList = btnMaterialList;
    _lbIndicator = lbIndicator;
    _imgContentBg = imgContentBg;
    _logView = logView;
    _tipsView = tipsView;
    _logView.hidden = NO;
    _tipsView.hidden = YES;

    [self initLogView];
    [self initTipsView];

    [btnMaintenanceLog addTarget:self action:@selector(btnClick:) forControlEvents:UIControlEventTouchUpInside];
    [btnMaterialList addTarget:self action:@selector(btnClick:) forControlEvents:UIControlEventTouchUpInside];
    
    [self reloadData];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(reloadData) name:kDataChangeNoti object:nil];
}

- (void)actionSettings:(UIButton *)btn {
    PCAboutViewController *vc = [PCAboutViewController new];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)btnClick:(UIButton *)btn {
    _btnMaintenanceLog.selected = NO;
    _btnMaterialList.selected = NO;
    
    btn.selected = YES;
    if (btn == _btnMaintenanceLog) {
        [_lbIndicator mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(_btnMaintenanceLog);
            make.bottom.equalTo(_btnMaintenanceLog);
            make.height.mas_equalTo(2);
            make.width.mas_equalTo(30);
        }];
        _imgContentBg.image = [UIImage imageNamed:@"home_content_bg1"];
        _logView.hidden = NO;
        _tipsView.hidden = YES;
    } else if (btn == _btnMaterialList) {
        [_lbIndicator mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(_btnMaterialList);
            make.bottom.equalTo(_btnMaterialList);
            make.height.mas_equalTo(2);
            make.width.mas_equalTo(30);
        }];
        
        _imgContentBg.image = [UIImage imageNamed:@"home_content_bg2"];
        _logView.hidden = YES;
        _tipsView.hidden = NO;
    }
}

- (void)initLogView {
    UIView *vContent = _logView;
    
    UITextField *tfSearch = [UITextField new];
    tfSearch.placeholder = @"please search";
    tfSearch.backgroundColor = [PCTool PCGetColor:@"#E8FFF5"];
    tfSearch.clipsToBounds = YES;
    tfSearch.layer.cornerRadius = 20;
    [vContent addSubview:tfSearch];
    
    UIView *leftview = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 30, 34)];
    tfSearch.leftView = leftview;
    tfSearch.leftViewMode = UITextFieldViewModeAlways;
    
    UIImageView *imgLeft = [[UIImageView alloc] initWithFrame:CGRectMake(6, 8, 18, 18)];
    imgLeft.image = [UIImage imageNamed:@"home_search"];
    [leftview addSubview:imgLeft];

    self.searchTextField = tfSearch;
    [self.searchTextField addTarget:self
                           action:@selector(textFieldDidChange:)
                 forControlEvents:UIControlEventEditingChanged];
    
    [tfSearch mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(0);
        make.height.mas_equalTo(40);
    }];
    
    CGFloat itemWidth = (SCREEN_WIDTH_pc - 40)/2;
    CGFloat itemHeight = 190;
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(itemWidth, itemHeight);
    layout.minimumLineSpacing = 10;
    
    UICollectionView *collectView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectView.delegate = self;
    collectView.dataSource = self;
    [collectView registerClass:[PCHomeCollectionCell class] forCellWithReuseIdentifier:@"PCHomeCollectionCell"];
    [vContent addSubview:collectView];
    _collectView = collectView;
    
//    UITableView *table = [UITableView new];
//    table.delegate = self;
//    table.dataSource = self;
//    table.backgroundColor = [UIColor clearColor];
//    table.separatorStyle = UITableViewCellSeparatorStyleNone;
//    table.estimatedRowHeight = 100;
//    table.rowHeight = 130;
//    [table registerClass:[ELLeasingRecordCell class] forCellReuseIdentifier:@"ELLeasingRecordCell"];
//    [vContent addSubview:table];
//    _logTable = table;
    
    [collectView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.top.equalTo(tfSearch.mas_bottom).offset(5);
        make.bottom.mas_equalTo(-100);
    }];
    
    UIView *vNoData = [UIView new];
    [vContent addSubview:vNoData];
    [vNoData mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.centerY.mas_equalTo(50);
        make.height.mas_equalTo(300);
    }];
    
    UIImageView *imgNodata = [UIImageView new];
    imgNodata.image = [UIImage imageNamed:@"home_nodata"];
    [vNoData addSubview:imgNodata];
    _vNodata = vNoData;
    
    UILabel *lbNodata = [UILabel new];
    lbNodata.text = @"No maintenance logs available at the moment";
    lbNodata.textColor = [PCTool PCGetColor:@"#CCCCCC"];
    lbNodata.numberOfLines = 0;
    lbNodata.textAlignment = NSTextAlignmentCenter;
    lbNodata.font = [UIFont systemFontOfSize:14];
    [vNoData addSubview:lbNodata];
    
    [imgNodata mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.mas_offset(10);
    }];
    
    [lbNodata mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.equalTo(imgNodata.mas_bottom).offset(10);
        make.width.mas_equalTo(180);
    }];
    
    CGFloat btnWidth = SCREEN_WIDTH_pc - 40;
    CGFloat btnHeight = 48;
    UIImage *image = [PCTool PCImageWithColor:[PCTool PCGetColor:@"#01E168"] size:CGSizeMake(btnWidth, btnHeight)];
    UIButton *btnSave = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnSave setTitle:@"Add Maintenance Log" forState:UIControlStateNormal];
    [btnSave setImage:[UIImage imageNamed:@"home_add"] forState:UIControlStateNormal];
    [btnSave setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [btnSave setBackgroundImage:image forState:UIControlStateNormal];
    btnSave.clipsToBounds = YES;
    btnSave.layer.cornerRadius = btnHeight/2;
    btnSave.imageEdgeInsets = UIEdgeInsetsMake(0, -10, 0, 0);
    btnSave.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    [vContent addSubview:btnSave];
    
    [btnSave mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(20);
        make.right.mas_equalTo(-20);
        make.bottom.mas_equalTo(-34);
        make.height.mas_equalTo(btnHeight);
    }];
    
    [btnSave addTarget:self action:@selector(actionAdd) forControlEvents:UIControlEventTouchUpInside];
}

- (void)actionAdd {
    PCAddMaintenanceLogView *addView = [[PCAddMaintenanceLogView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH_pc, kPCAddMaintenanceLogViewHeight)];
    [addView show];
}

- (void)initTipsView {
    NSString *path = [[NSBundle mainBundle] pathForResource:@"material" ofType:@"plist"];
    _tipsArray = [NSMutableArray arrayWithContentsOfFile:path];
    
    UIView *vContent = _tipsView;
    
    UILabel *lbTitle = [UILabel new];
    lbTitle.text = @"List of Plant Maintenance Supplies";
    lbTitle.textColor = [UIColor blackColor];
    lbTitle.font = [UIFont boldSystemFontOfSize:16];
    [vContent addSubview:lbTitle];
    
    UIImageView *imgLeftQuote = [UIImageView new];
    imgLeftQuote.image = [UIImage imageNamed:@"home_leftquote"];
    [vContent addSubview:imgLeftQuote];
    
    UIImageView *imgRightQuote = [UIImageView new];
    imgRightQuote.image = [UIImage imageNamed:@"home_rightquote"];
    [vContent addSubview:imgRightQuote];
    
    UILabel *lbSeparator = [UILabel new];
    lbSeparator.backgroundColor = [PCTool PCGetColor:@"#EDEDED"];
    [vContent addSubview:lbSeparator];
    
    [lbTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.mas_equalTo(0);
    }];
    
    [lbSeparator mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.equalTo(lbTitle.mas_bottom).offset(10);
        make.right.mas_equalTo(-15);
        make.height.mas_equalTo(1);
    }];
    
    [imgLeftQuote mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(lbTitle.mas_left).offset(-20);
        make.centerY.equalTo(lbTitle);
    }];
    
    [imgRightQuote mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(lbTitle.mas_right).offset(20);
        make.centerY.equalTo(lbTitle);
    }];
    
    UITableView *tipTable = [UITableView new];
    tipTable.delegate = self;
    tipTable.dataSource = self;
    tipTable.backgroundColor = [UIColor clearColor];
    tipTable.separatorStyle = UITableViewCellSeparatorStyleNone;
    tipTable.estimatedRowHeight = 50;
    [tipTable registerClass:[PCTipsTableCell class] forCellReuseIdentifier:@"PCTipsTableCell"];
    [vContent addSubview:tipTable];
    _listTable = tipTable;
    
    [tipTable mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.equalTo(lbSeparator.mas_bottom).offset(-10);
        make.bottom.mas_equalTo(0);
    }];
}

- (void)reloadData {
    [self.dataArray removeAllObjects];
    [self.dataArray addObjectsFromArray:SharedDataManager.logArray];
    
    [self.collectView reloadData];
}

- (void)searchText:(NSString *)text {
    _isSearching = YES;
    if (text.length == 0) {
        _isSearching = NO;
        [self reloadData];
        return;
    }
    
    NSMutableArray *tmpArray = [NSMutableArray array];
    for (PCLogModel *model in self.dataArray) {
        if ([model.plantName rangeOfString:text].location != NSNotFound ||
            [model.content rangeOfString:text].location != NSNotFound ||
            [model.maintenanceLocation rangeOfString:text].location != NSNotFound) {
            [tmpArray addObject:model];
        }
    }
    
    [self.searchArray removeAllObjects];
    [self.searchArray addObjectsFromArray:tmpArray];
    
    [self.collectView reloadData];
}

- (void)textFieldDidChange:(UITextField *)textField {
    NSString *searchText = textField.text;
    
    // 去除前后空格
    searchText = [searchText stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    
    // 如果搜索文本为空或太短，可以不做处理或显示全部数据
    if (searchText.length == 0) {
        _isSearching = NO;
        [self reloadData];
        return;
    }
    
    // 延迟搜索，避免频繁请求
//    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(performSearchWithText:) object:self.lastSearchText];
//    self.lastSearchText = searchText;
//    [self performSelector:@selector(performSearchWithText:) withObject:searchText afterDelay:0.5];
    [self searchText:searchText];
}

- (NSMutableArray *)getSourceArray {
    NSMutableArray *array = self.dataArray;
    if (_isSearching) {
        array = self.searchArray;
    }
    
    return array;
}

#pragma mark - table
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    NSInteger count = 1;
    if (_listTable == tableView) {
        count = _tipsArray.count;
    }
    
    return count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSInteger count = 1;
    if (_listTable == tableView) {
        NSDictionary *dic = _tipsArray[section];
        count = [dic[@"list"] count];
    }
    
    return count;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    PCTipsTableHeader *header = nil;
    
    if (tableView == _listTable) {
        header = [PCTipsTableHeader new];
        NSDictionary *dic = _tipsArray[section];
        header.imgIcon.image = [UIImage imageNamed:dic[@"icon"]];
        header.lbTitle.text = dic[@"title"];
    }
    
    return header;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    CGFloat height = 0;
    if (tableView == _listTable) {
        height = 30;
    }
    
    return height;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [UITableViewCell new];
    if (tableView == _logTable) {
        
    } else if (tableView == _listTable) {
        PCTipsTableCell *tmpCell = [tableView dequeueReusableCellWithIdentifier:@"PCTipsTableCell"];
        
        NSDictionary *dic = _tipsArray[indexPath.section][@"list"][indexPath.row];
        if (indexPath.section == 0) {
            tmpCell.lbIcon.backgroundColor = [PCTool PCGetColor:@"#FAE92C"];
        } else {
            tmpCell.lbIcon.backgroundColor = [PCTool PCGetColor:@"#8C6CFD"];
        }
        
        tmpCell.lbTitle.text = dic[@"title"];
        tmpCell.lbDesc.text = dic[@"content"];
        
        cell = tmpCell;
    }
    
    return cell;
}

- (void)detailRow:(NSIndexPath *)idxPath {
    PCAddMaintenanceLogView *addView = [[PCAddMaintenanceLogView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH_pc, kPCAddMaintenanceLogViewHeight)];
    addView.logModel = [self getSourceArray][idxPath.row];
    [addView show];
}

- (void)deleteRow:(NSIndexPath *)idxPath {
    __weak __typeof__(self) weakSelf = self;
    PCAlertView *alertView = [[PCAlertView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH_pc-58*2, 158)];
    alertView.title = @"Confirm Delete";
    alertView.content = @"Cannot be restored after deletion. Are you sure you want to delete it?";
    alertView.okBlock = ^{
        PCLogModel *model = [weakSelf getSourceArray][idxPath.row];
        [SharedDataManager deleteLog:model];
    };
    [alertView show];
}

#pragma mark - collectionView
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    NSInteger count = [self getSourceArray].count;
    if (count == 0) {
        _vNodata.hidden = NO;
    } else {
        _vNodata.hidden = YES;
    }
    
    return count;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    PCHomeCollectionCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"PCHomeCollectionCell" forIndexPath:indexPath];
    cell.idxPath = indexPath;

    PCLogModel *model = [self getSourceArray][indexPath.row];
    cell.lbTitle.text = model.plantName;
    cell.lbContent.text = model.maintenanceLocation;
    
    NSDateFormatter *formatter = [NSDateFormatter new];
    [formatter setDateFormat:@"MMM dd, yyyy"];
    cell.lbDate.text = [formatter stringFromDate:model.date];
    
    __weak __typeof__(self) weakSelf = self;
    cell.detailBlock = ^(NSIndexPath *idxPath) {
        [weakSelf detailRow:idxPath];
    };
    
    cell.deleteBlock = ^(NSIndexPath *idxPath) {
        [weakSelf deleteRow:idxPath];
    };
    
    return cell;
}

@end
