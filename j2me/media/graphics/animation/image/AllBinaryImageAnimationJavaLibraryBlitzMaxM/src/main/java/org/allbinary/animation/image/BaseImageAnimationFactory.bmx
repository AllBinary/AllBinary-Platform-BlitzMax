' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AnimationInterfaceFactoryInterface Image AnimationBehaviorFactory Exception AnimationFactoryImageScaleUtil AnimationFactoryInitializationVisitor ScaleProperties NullAnimationFactory Animation CommonSeps CommonLabels StringMaker

Type BaseImageAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field animationFactoryImageScaleUtil_t:AnimationFactoryImageScaleUtil
    Field image_BaseImageAnimationFactory_t:Image
    Field animationBehaviorFactory_t:AnimationBehaviorFactory
    Field sequenceArray_BaseImageAnimationFactory:Int[]
    Field animationFactoryInitializationVisitor_t:AnimationFactoryInitializationVisitor
    Field scaleProperties_t:ScaleProperties

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseImageAnimationFactory()
        Self.animationFactoryImageScaleUtil_t = AnimationFactoryImageScaleUtil_S.getInstance()
        Self.scaleProperties_t = ScaleProperties_S.jc().instance
    End Method
    

    Method jinit_BaseImageAnimationFactory:BaseImageAnimationFactory(image_l:Image, sequenceArray:Int[], width:Int, height:Int, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jfields_BaseImageAnimationFactory()
        Self.animationFactoryInitializationVisitor_t = New AnimationFactoryInitializationVisitor.jinit_AnimationFactoryInitializationVisitor()
        Self.image_BaseImageAnimationFactory_t = image_l
        Self.animationFactoryInitializationVisitor_t.width = width
        Self.animationFactoryInitializationVisitor_t.height = height
        Self.animationBehaviorFactory_t = animationBehaviorFactory_l
        Self.sequenceArray_BaseImageAnimationFactory = sequenceArray
        Self.animationFactoryInitializationVisitor_t.dx = dx
        Self.animationFactoryInitializationVisitor_t.dy = dy
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return NullAnimationFactory_S.getFactoryInstance().getInstance(instanceId)
    End Method
    

    Method getImage:Image()
        Return Self.image_BaseImageAnimationFactory_t
    End Method
    

    Method getSequenceArray:Int[]()
        Return Self.sequenceArray_BaseImageAnimationFactory
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
        Self.scaleProperties_t = scaleProperties_l
        If Self.scaleProperties_t.shouldScale Then
            Self.scaleProperties_t.scaleWidth = JR.d2i((Float(Self.animationFactoryInitializationVisitor_t.width) * Self.scaleProperties_t.scaleX))
            Self.scaleProperties_t.scaleHeight = JR.d2i((Float(Self.animationFactoryInitializationVisitor_t.height) * Self.scaleProperties_t.scaleY))
        Else
        End If
    End Method
    

    Method getAnimationFactoryInitializationVisitorP:AnimationFactoryInitializationVisitor()
        Return Self.animationFactoryInitializationVisitor_t
    End Method
    

    Method getScalePropertiesP:ScaleProperties()
        Return Self.scaleProperties_t
    End Method
    

    Method toString:String()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        stringBuffer.append(commonLabels_l.HEIGHT_LABEL)
        stringBuffer.appendint(Self.image_BaseImageAnimationFactory_t.getHeight())
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(Self.animationFactoryInitializationVisitor_t.toString())
        Return stringBuffer.toString()
    End Method
End Type

Type BaseImageAnimationFactory_S
    Global jinst:BaseImageAnimationFactory_S

    Function jc:BaseImageAnimationFactory_S()
        If jinst = Null Then
            jinst = New BaseImageAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactoryBase:BaseImageAnimationFactory(image_l:Image, sequenceArray:Int[], width:Int, height:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Return New BaseImageAnimationFactory.jinit_BaseImageAnimationFactory(image_l, sequenceArray, width, height, 0, 0, animationBehaviorFactory_l)
    End Function
End Type

