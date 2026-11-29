' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseResourceAnimationInterfaceFactoryInterfaceFactory StdUtil ImageCacheFactory Exception StringMaker ProgressCanvasFactory ProgressCanvas TouchButtonBlankResource TouchButtonResource TouchButtonGenericActionResource TouchButtonStartResource TouchButtonUpResource TouchButtonDownResource TouchButtonTurnLeftResource TouchButtonTurnRightResource TouchButtonStrafeLeftResource TouchButtonStrafeRightResource Image NullAnimationFactory OperatingSystemFactory ImageCompleteUtil OneRowSpriteIndexedAnimationFactory AnimationBehaviorFactory ImageCache ResourceLoadingLevelFactory Features OpenGLFeatureFactory

Type TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory Extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
    

    Method jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory:TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory(name:String)
        Self.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory(name, StdUtil_S.getInstance().createHashtable(), StdUtil_S.getInstance().createHashtable(), StdUtil_S.getInstance().createHashtable())
        Return Self
    End Method
    

    Method init(level:Int)
        Self.initImageCache(ImageCacheFactory_S.getInstance(), level)
    End Method
    

    Method initImageCache(imageCache_l:ImageCache, level:Int)
        If Self.isInitialized() Then
            Return
        End If
        Local portion:Int = 140
        Local loadingString:String = New StringMaker.jinit_StringMaker().append(Self.toString()).append(" Loading: ").toString()
        Local index:Int = 0
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        Local touchButtonBlankResource_l:TouchButtonResource = TouchButtonBlankResource_S.getInstance()
        Local touchButtonGenericActionResource_l:TouchButtonResource = TouchButtonGenericActionResource_S.getInstance()
        Local touchButtonStartResource_l:TouchButtonResource = TouchButtonStartResource_S.getInstance()
        Local touchButtonUpResource_l:TouchButtonResource = TouchButtonUpResource_S.getInstance()
        Local touchButtonDownResource_l:TouchButtonResource = TouchButtonDownResource_S.getInstance()
        Local touchButtonTurnLeftResource_l:TouchButtonResource = TouchButtonTurnLeftResource_S.getInstance()
        Local touchButtonTurnRightResource_l:TouchButtonResource = TouchButtonTurnRightResource_S.getInstance()
        Local touchButtonStrafeLeftResource_l:TouchButtonResource = TouchButtonStrafeLeftResource_S.getInstance()
        Local touchButtonStrafeRightResource_l:TouchButtonResource = TouchButtonStrafeRightResource_S.getInstance()
        Local touchButtonBlankResourceImage:Image = imageCache_l.getWithKey(touchButtonBlankResource_l.RESOURCE)
        Local touchButtonGenericActionResourceImage:Image = imageCache_l.getWithKey(touchButtonGenericActionResource_l.RESOURCE)
        Local touchButtonStartResourceImage:Image = imageCache_l.getWithKey(touchButtonStartResource_l.RESOURCE)
        Local touchButtonUpResourceImage:Image = imageCache_l.getWithKey(touchButtonUpResource_l.RESOURCE)
        Local touchButtonDownResourceImage:Image = imageCache_l.getWithKey(touchButtonDownResource_l.RESOURCE)
        Local touchButtonTurnLeftResourceImage:Image = imageCache_l.getWithKey(touchButtonTurnLeftResource_l.RESOURCE)
        Local touchButtonTurnRightResourceImage:Image = imageCache_l.getWithKey(touchButtonTurnRightResource_l.RESOURCE)
        Local touchButtonStrafeLeftResourceImage:Image = imageCache_l.getWithKey(touchButtonStrafeLeftResource_l.RESOURCE)
        Local touchButtonStrafeRightResourceImage:Image = imageCache_l.getWithKey(touchButtonStrafeRightResource_l.RESOURCE)
        Local nullAnimationFactory_l:NullAnimationFactory = NullAnimationFactory_S.getFactoryInstance()
        If OperatingSystemFactory_S.getInstance().getOperatingSystemInstance().isOverScan() Then
            imageCache_l.getWithKey(TouchButtonStartResource_S.getInstance().HINT)
        End If
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        Local imageCompleteUtil_l:ImageCompleteUtil = ImageCompleteUtil_S.getInstance()
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        imageCompleteUtil_l.waitForImage(touchButtonBlankResourceImage, touchButtonBlankResource_l.RESOURCE)
        Self.add(touchButtonBlankResource_l.RESOURCE, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonBlankResourceImage, AnimationBehaviorFactory_S.getInstance()))
        Self.add(touchButtonBlankResource_l.HINT, nullAnimationFactory_l)
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        imageCompleteUtil_l.waitForImage(touchButtonGenericActionResourceImage, touchButtonGenericActionResource_l.RESOURCE)
        Self.add(touchButtonGenericActionResource_l.RESOURCE, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonGenericActionResourceImage, AnimationBehaviorFactory_S.getInstance()))
        Self.add(touchButtonGenericActionResource_l.HINT, nullAnimationFactory_l)
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        imageCompleteUtil_l.waitForImage(touchButtonStartResourceImage, touchButtonStartResource_l.RESOURCE)
        Self.add(touchButtonStartResource_l.RESOURCE, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonStartResourceImage, AnimationBehaviorFactory_S.getInstance()))
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        imageCompleteUtil_l.waitForImage(touchButtonUpResourceImage, touchButtonUpResource_l.RESOURCE)
        Self.add(touchButtonUpResource_l.RESOURCE, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonUpResourceImage, AnimationBehaviorFactory_S.getInstance()))
        Self.add(touchButtonUpResource_l.HINT, nullAnimationFactory_l)
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        imageCompleteUtil_l.waitForImage(touchButtonDownResourceImage, touchButtonDownResource_l.RESOURCE)
        Self.add(touchButtonDownResource_l.RESOURCE, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonDownResourceImage, AnimationBehaviorFactory_S.getInstance()))
        Self.add(touchButtonDownResource_l.HINT, nullAnimationFactory_l)
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        imageCompleteUtil_l.waitForImage(touchButtonTurnLeftResourceImage, touchButtonTurnLeftResource_l.RESOURCE)
        Self.add(touchButtonTurnLeftResource_l.RESOURCE, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonTurnLeftResourceImage, AnimationBehaviorFactory_S.getInstance()))
        Self.add(touchButtonTurnLeftResource_l.HINT, nullAnimationFactory_l)
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        imageCompleteUtil_l.waitForImage(touchButtonTurnRightResourceImage, touchButtonTurnRightResource_l.RESOURCE)
        Self.add(touchButtonTurnRightResource_l.RESOURCE, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonTurnRightResourceImage, AnimationBehaviorFactory_S.getInstance()))
        Self.add(touchButtonTurnRightResource_l.HINT, nullAnimationFactory_l)
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        imageCompleteUtil_l.waitForImage(touchButtonStrafeLeftResourceImage, touchButtonStrafeLeftResource_l.RESOURCE)
        Self.add(touchButtonStrafeLeftResource_l.RESOURCE, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonStrafeLeftResourceImage, AnimationBehaviorFactory_S.getInstance()))
        Self.add(touchButtonStrafeLeftResource_l.HINT, nullAnimationFactory_l)
        progressCanvas_l.addPortion(portion, loadingString, JR.postAddI(index, 1))
        imageCompleteUtil_l.waitForImage(touchButtonStrafeRightResourceImage, touchButtonStrafeRightResource_l.RESOURCE)
        Self.add(touchButtonStrafeRightResource_l.RESOURCE, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonStrafeRightResourceImage, AnimationBehaviorFactory_S.getInstance()))
        Self.add(touchButtonStrafeRightResource_l.HINT, nullAnimationFactory_l)
        If OperatingSystemFactory_S.getInstance().getOperatingSystemInstance().isOverScan() Then
            Local touchButtonStartHintResource:Image = imageCache_l.getWithKey(TouchButtonStartResource_S.getInstance().HINT)
            Self.add(touchButtonStartResource_l.HINT, OneRowSpriteIndexedAnimationFactory_S.createFactory(touchButtonStartHintResource, AnimationBehaviorFactory_S.getInstance()))
        Else
            Self.add(touchButtonStartResource_l.HINT, nullAnimationFactory_l)
        End If
        Super.init(level)
    End Method
    

    Method isLoadingLevel:Int(level:Int)
        Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
        If level = resourceLoadingLevelFactory_l.LOAD_TOUCH.getLevel() Then
            Return True
        Else
            Return Super.isLoadingLevel(level)
        End If
        Return False
    End Method
    

    Method isFeature:Int()
        If (Not Features_S.getInstance().isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_S
    Global jinst:TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_S

    Function jc:TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_S()
        If jinst = Null Then
            jinst = New TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactory:TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory()
        Return New TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory("TouchButton Animations")
    End Function
End Type

