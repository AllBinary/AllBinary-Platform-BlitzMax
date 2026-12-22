' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface AngleFactory GameConfigurationCentral NullRotationAnimation AngleInfo AnimationBehavior Animation Exception ScaleProperties

Type RotationAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    Field totalAngle_RotationAnimationFactory:Int
    Field angleIncrement_RotationAnimationFactory:Int
    

    Method jinit_RotationAnimationFactory:RotationAnimationFactory(totalAngle:Int, angleIncrement:Int)
        Self.totalAngle_RotationAnimationFactory = totalAngle
        Self.angleIncrement_RotationAnimationFactory = angleIncrement
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local jhaN68597:AngleInfo = AngleInfo_S.getInstance(Self.angleIncrement_RotationAnimationFactory); Return NullRotationAnimation_S.createTotalAngle(jhaN68597, Self.totalAngle_RotationAnimationFactory, AnimationBehavior_S.getInstance())
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Local jhaN68752:AngleInfo = AngleInfo_S.getInstance(Self.angleIncrement_RotationAnimationFactory); Return NullRotationAnimation_S.createTotalAngle(jhaN68752, Self.totalAngle_RotationAnimationFactory, AnimationBehavior_S.getInstance())
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type RotationAnimationFactory_S
    Global jinst:RotationAnimationFactory_S

    Function jc:RotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New RotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactory:RotationAnimationFactory()
        Local totalAngle:Int = AngleFactory_S.getInstance().TOTAL_ANGLE
        Return New RotationAnimationFactory.jinit_RotationAnimationFactory(totalAngle, JR.toShort(Int((totalAngle / JR.nzI(GameConfigurationCentral_S.getInstance().getGameControlFidelity())))))
    End Function
End Type

