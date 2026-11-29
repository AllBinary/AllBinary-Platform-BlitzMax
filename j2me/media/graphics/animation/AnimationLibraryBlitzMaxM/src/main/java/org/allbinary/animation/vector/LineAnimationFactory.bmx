' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses AnimationInterfaceFactoryInterface BasicColor LineAnimation Animation Exception ScaleProperties

Type LineAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field basicColor_LineAnimationFactory_t:BasicColor
    

    Method jinit_LineAnimationFactory:LineAnimationFactory(basicColor_l:BasicColor)
        Self.basicColor_LineAnimationFactory_t = basicColor_l
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return New LineAnimation.jinit_LineAnimation(Self.basicColor_LineAnimationFactory_t)
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type LineAnimationFactory_S
    Global jinst:LineAnimationFactory_S

    Function jc:LineAnimationFactory_S()
        If jinst = Null Then
            jinst = New LineAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

