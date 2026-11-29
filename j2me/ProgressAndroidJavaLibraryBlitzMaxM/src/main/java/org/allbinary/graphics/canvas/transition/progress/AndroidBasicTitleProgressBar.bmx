' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses ProgressCanvas DisplayChangeEventListener NullRunnable ARunnable AndroidUtil Activity Image NullImage NullAnimationFactory Animation DisplayChangeEventHandler BasicColor ResourceUtil JInteger GameFeatureImageCacheFactory ImageCacheFactory Exception ShowTitleProgressBarRunnable DismissTitleProgressBarRunnable TitleProgressBarSetProgressRunnable TitleProgressBarPortionSetProgressRunnable DisplayInfoSingleton ImageAnimation AnimationBehavior ForcedLogUtil EventStrings AllBinaryEventObject ExceptionUtil DisplayChangeEvent IllegalArgumentException Features MainFeatureFactory ImageScaleUtil PreResourceImageUtil Graphics

Type AndroidBasicTitleProgressBar Extends ProgressCanvas Implements DisplayChangeEventListener
    Field showTitleProgressBarRunnable_AndroidBasicTitleProgressBar:ARunnable
    Field dismissTitleProgressBarRunnable_AndroidBasicTitleProgressBar:ARunnable
    Field titleProgressDialogPortionSetProgressRunnable_AndroidBasicTitleProgressBar:ARunnable
    Field titleProgressDialogSetProgressRunnable_AndroidBasicTitleProgressBar:ARunnable
    Field midletActivity_AndroidBasicTitleProgressBar:Activity
    Field portion_AndroidBasicTitleProgressBar:Int
    Field IMAGE_AndroidBasicTitleProgressBar_u5:Image[]
    Field image_AndroidBasicTitleProgressBar_u0_t:Image
    Field animation_AndroidBasicTitleProgressBar_t:Animation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidBasicTitleProgressBar()
        Self.showTitleProgressBarRunnable_AndroidBasicTitleProgressBar = NullRunnable_S.getInstance()
        Self.dismissTitleProgressBarRunnable_AndroidBasicTitleProgressBar = NullRunnable_S.getInstance()
        Self.titleProgressDialogPortionSetProgressRunnable_AndroidBasicTitleProgressBar = NullRunnable_S.getInstance()
        Self.titleProgressDialogSetProgressRunnable_AndroidBasicTitleProgressBar = NullRunnable_S.getInstance()
        Self.midletActivity_AndroidBasicTitleProgressBar = AndroidUtil_S.jc().NULL_ACTIVITY
        Self.portion_AndroidBasicTitleProgressBar = 0
        Self.IMAGE_AndroidBasicTitleProgressBar_u5 = New Image[4]
        Self.image_AndroidBasicTitleProgressBar_u0_t = NullImage_S.jc().NULL_IMAGE
        Self.animation_AndroidBasicTitleProgressBar_t = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
    End Method
    

    Method jinit_AndroidBasicTitleProgressBar:AndroidBasicTitleProgressBar(title:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ProgressCanvas(title, backgroundBasicColor, foregroundBasicColor)
        Self.jfields_AndroidBasicTitleProgressBar()
        Self.init()
        DisplayChangeEventHandler_S.getInstance().addListenerInterface(Self)
        Local size:Int = Self.IMAGE_AndroidBasicTitleProgressBar_u5.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.IMAGE_AndroidBasicTitleProgressBar_u5[index] = NullImage_S.jc().NULL_IMAGE
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method init()
        Try
            If AndroidBasicTitleProgressBar_S.jc().background <> 0 Then
                ResourceUtil_S.getInstance().addResource(AndroidBasicTitleProgressBar_S.jc().RESOURCE, New JInteger.jinit_JInteger(AndroidBasicTitleProgressBar_S.jc().background))
                GameFeatureImageCacheFactory_S.init()
                Self.image_AndroidBasicTitleProgressBar_u0_t = ImageCacheFactory_S.getInstance().getWithKey(AndroidBasicTitleProgressBar_S.jc().RESOURCE)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.INIT, e)
        End Try
    End Method
    

    Method initActivity(activity_l:Activity)
        Try
            If Self.midletActivity_AndroidBasicTitleProgressBar <> activity_l Then
                Self.midletActivity_AndroidBasicTitleProgressBar = activity_l
                Self.showTitleProgressBarRunnable_AndroidBasicTitleProgressBar = New ShowTitleProgressBarRunnable.jinit_ShowTitleProgressBarRunnable(Self.midletActivity_AndroidBasicTitleProgressBar, Self)
                Self.dismissTitleProgressBarRunnable_AndroidBasicTitleProgressBar = New DismissTitleProgressBarRunnable.jinit_DismissTitleProgressBarRunnable(Self.midletActivity_AndroidBasicTitleProgressBar, Self)
                Self.titleProgressDialogSetProgressRunnable_AndroidBasicTitleProgressBar = New TitleProgressBarSetProgressRunnable.jinit_TitleProgressBarSetProgressRunnable(Self.midletActivity_AndroidBasicTitleProgressBar, Self)
                Self.titleProgressDialogPortionSetProgressRunnable_AndroidBasicTitleProgressBar = New TitleProgressBarPortionSetProgressRunnable.jinit_TitleProgressBarPortionSetProgressRunnable(Self.midletActivity_AndroidBasicTitleProgressBar, Self)
                Self.loadProgressImages()
            End If
            Self.updateCurrent()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.INIT, e)
        End Try
    End Method
    

    Method updateCurrent()
        Try
            If (Not Self.isBackground()) Then
                Self.animation_AndroidBasicTitleProgressBar_t = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
            ElseIf AndroidBasicTitleProgressBar_S.jc().background <> 0 Then
                Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
                Local currentImage:Image
                If displayInfo.isPortrait() Then
                    currentImage = Self.getImage(0)
                Else
                    currentImage = Self.getImage(2)
                End If
                If currentImage = Null Then
                    Self.animation_AndroidBasicTitleProgressBar_t = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
                Else
                    Self.animation_AndroidBasicTitleProgressBar_t = New ImageAnimation.jinit_ImageAnimation(currentImage, AnimationBehavior_S.getInstance())
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.UPDATE, e)
        End Try
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
        Try
            Self.loadProgressImages()
            Self.updateCurrent()
        Catch e:Exception
            Self.logUtil_t.putF(Self.commonStrings_t.EXCEPTION_LABEL + ExceptionUtil_S.getInstance().getStackTrace(e), Self, Self.canvasStrings_t.ON_DISPLAY_CHANGE_EVENT)
            Self.animation_AndroidBasicTitleProgressBar_t = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
        End Try
    End Method
    

    Method loadProgressImages()
        Try
            Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
            Local lastWidth:Int = displayInfo.getLastWidth()
            Local lastHeight:Int = displayInfo.getLastHeight()
            If displayInfo.isPortraitWH(lastWidth, lastHeight) Then
                Self.setImages(0, lastWidth, lastHeight)
            Else
                Self.setImages(2, lastWidth, lastHeight)
            End If
        Catch e:IllegalArgumentException
            Self.logUtil_t.putF("IllegalArgumentException " + ExceptionUtil_S.getInstance().getStackTrace(e), Self, "loadProgressImages")
            Self.animation_AndroidBasicTitleProgressBar_t = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
        Catch e:Exception
            Self.logUtil_t.putF(Self.commonStrings_t.EXCEPTION_LABEL + ExceptionUtil_S.getInstance().getStackTrace(e), Self, "loadProgressImages")
            Self.animation_AndroidBasicTitleProgressBar_t = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
        End Try
    End Method
    

    Method isInitialized:Int()
        If Self.midletActivity_AndroidBasicTitleProgressBar <> AndroidUtil_S.jc().NULL_ACTIVITY Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method start()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.START_METHOD_NAME)
            Super.start()
            Self.midletActivity_AndroidBasicTitleProgressBar.runOnUiThread(Self.showTitleProgressBarRunnable_AndroidBasicTitleProgressBar)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.START_METHOD_NAME, e)
        End Try
    End Method
    

    Method end_()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.END_METHOD_NAME)
            Self.midletActivity_AndroidBasicTitleProgressBar.runOnUiThread(Self.dismissTitleProgressBarRunnable_AndroidBasicTitleProgressBar)
            Super.end_()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.END_METHOD_NAME, e)
        End Try
    End Method
    

    Method addEarlyPortion(value:Int, text:String, index:Int)
        Try
            Self.portion_AndroidBasicTitleProgressBar = value
            Super.addEarlyPortion(value, text, index)
            If Self.midletActivity_AndroidBasicTitleProgressBar <> AndroidUtil_S.jc().NULL_ACTIVITY Then
                Self.midletActivity_AndroidBasicTitleProgressBar.runOnUiThread(Self.titleProgressDialogPortionSetProgressRunnable_AndroidBasicTitleProgressBar)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.ADD_PORTION, e)
        End Try
    End Method
    

    Method addPortion(value:Int, text:String, index:Int)
        Try
            Self.portion_AndroidBasicTitleProgressBar = value
            Super.addPortion(value, text, index)
            Self.midletActivity_AndroidBasicTitleProgressBar.runOnUiThread(Self.titleProgressDialogPortionSetProgressRunnable_AndroidBasicTitleProgressBar)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.ADD_PORTION, e)
        End Try
    End Method
    

    Method addNormalPortion(value:Int, text:String)
        Try
            Self.portion_AndroidBasicTitleProgressBar = value
            Super.addNormalPortion(value, text)
            Self.midletActivity_AndroidBasicTitleProgressBar.runOnUiThread(Self.titleProgressDialogPortionSetProgressRunnable_AndroidBasicTitleProgressBar)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.ADD_PORTION, e)
        End Try
    End Method
    

    Method setValue(value:Int)
        Try
            Super.setValue(value)
            Self.midletActivity_AndroidBasicTitleProgressBar.runOnUiThread(Self.titleProgressDialogSetProgressRunnable_AndroidBasicTitleProgressBar)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setValue", e)
        End Try
    End Method
    

    Method waitUntilDisplayed()
    End Method
    

    Method setImages(index:Int, lastWidth:Int, lastHeight:Int)
        Local image_l:Image = Self.image_AndroidBasicTitleProgressBar_u0_t
        If image_l <> NullImage_S.jc().NULL_IMAGE Then
            If Features_S.getInstance().isFeature(MainFeatureFactory_S.getInstance().FULL_SCREEN) Then
                If Self.IMAGE_AndroidBasicTitleProgressBar_u5[index] = NullImage_S.jc().NULL_IMAGE Then
                    Self.IMAGE_AndroidBasicTitleProgressBar_u5[index] = ImageScaleUtil_S.getInstance().createImage2(ImageCacheFactory_S.getInstance(), image_l, Float(lastWidth), Float(image_l.getWidth()), Float(lastHeight) - 20.0:Float, Float(image_l.getHeight()), False)
                End If
            Else
                Local nextIndex:Int = index + 1
                If Self.IMAGE_AndroidBasicTitleProgressBar_u5[nextIndex] = NullImage_S.jc().NULL_IMAGE Then
                    Self.IMAGE_AndroidBasicTitleProgressBar_u5[nextIndex] = ImageScaleUtil_S.getInstance().createImage2(ImageCacheFactory_S.getInstance(), image_l, Float(lastWidth), Float(image_l.getWidth()), Float(lastHeight) - 28.0:Float, Float(image_l.getHeight()), False)
                End If
            End If
        End If
    End Method
    

    Method initOpenGL(graphics_l:Graphics)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.INIT)
        Self.image_AndroidBasicTitleProgressBar_u0_t = GameFeatureImageCacheFactory_S.getInstance().getWithKey(AndroidBasicTitleProgressBar_S.jc().RESOURCE)
        Local preResourceImageUtil_l:PreResourceImageUtil = PreResourceImageUtil_S.getInstance()
        Local size:Int = Self.IMAGE_AndroidBasicTitleProgressBar_u5.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            If Self.IMAGE_AndroidBasicTitleProgressBar_u5[index] <> NullImage_S.jc().NULL_IMAGE Then
                Self.IMAGE_AndroidBasicTitleProgressBar_u5[index] = preResourceImageUtil_l.encapsulate(Self.IMAGE_AndroidBasicTitleProgressBar_u5[index])
            End If
                index :+ 1
            Wend
        End If
        Self.updateCurrent()
    End Method
    

    Method update(graphics_l:Graphics)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.UPDATE)
        Self.initOpenGL(graphics_l)
        Self.image_AndroidBasicTitleProgressBar_u0_t = GameFeatureImageCacheFactory_S.getInstance().getWithKey(AndroidBasicTitleProgressBar_S.jc().RESOURCE)
        Local preResourceImageUtil_l:PreResourceImageUtil = PreResourceImageUtil_S.getInstance()
        Local size:Int = Self.IMAGE_AndroidBasicTitleProgressBar_u5.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            If Self.IMAGE_AndroidBasicTitleProgressBar_u5[index] <> NullImage_S.jc().NULL_IMAGE Then
                preResourceImageUtil_l.update(graphics_l, Self.IMAGE_AndroidBasicTitleProgressBar_u5[index])
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method getImage:Image(index:Int)
        Local image_l:Image = NullImage_S.jc().NULL_IMAGE
        If Features_S.getInstance().isFeature(MainFeatureFactory_S.getInstance().FULL_SCREEN) Then
            image_l = Self.IMAGE_AndroidBasicTitleProgressBar_u5[index]
        Else
            image_l = Self.IMAGE_AndroidBasicTitleProgressBar_u5[index + 1]
        End If
        Return image_l
    End Method
    

    Method paint2(graphics_l:Graphics)
        Try
            Self.animation_AndroidBasicTitleProgressBar_t.paintXY(graphics_l, 0, 20)
            Super.paint2(graphics_l)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.canvasStrings_t.PAINT, e)
        End Try
    End Method
    

    Method setBackground(background:Int)
        Super.setBackground(background)
        Self.updateCurrent()
    End Method
    

    Method setPortion(portion:Int)
        Self.portion_AndroidBasicTitleProgressBar = portion
    End Method
    

    Method getPortion:Int()
        Return Self.portion_AndroidBasicTitleProgressBar
    End Method
End Type

Type AndroidBasicTitleProgressBar_S
    Global jinst:AndroidBasicTitleProgressBar_S
    Field RESOURCE:String
    Field background:Int

    Function jc:AndroidBasicTitleProgressBar_S()
        If jinst = Null Then
            jinst = New AndroidBasicTitleProgressBar_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.RESOURCE = "ProgressImage"
    End Method
    

    Function setBackgroundResource(background:Int)
        AndroidBasicTitleProgressBar_S.jc().background = background
    End Function
End Type

