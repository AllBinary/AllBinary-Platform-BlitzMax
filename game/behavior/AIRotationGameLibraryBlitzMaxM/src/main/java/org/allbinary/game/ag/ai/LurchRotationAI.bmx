' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses LurchAI IndexedAnimation RotationAnimationInterfaceCompositeInterface AllBinaryLayer GameInput RotationAnimationInterface AngleIncrementInfo

Type LurchRotationAI Extends LurchAI
    Field rotationAnimationInterface_LurchRotationAI:IndexedAnimation
    

    Method jinit_LurchRotationAI:LurchRotationAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_LurchAI(ownerLayerInterface, gameInput_l)
        Local rotationAnimationInterfaceCompositeInterface_l:RotationAnimationInterfaceCompositeInterface = RotationAnimationInterfaceCompositeInterface(Self.getOwnerLayerInterface())
        Self.rotationAnimationInterface_LurchRotationAI = rotationAnimationInterfaceCompositeInterface_l.getRotationAnimationInterface()
        Self.update()
        Return Self
    End Method
    

    Method reverse()
        Super.reverse()
        Self.update()
    End Method
    

    Method update()
        If Self.currentRelativeAngle = 0 Then
            Local rotationAnimationInterface_l:RotationAnimationInterface = jcast_LurchRotationAI_rotationanimationinterface(Self.rotationAnimationInterface_LurchRotationAI)
            Local angleIncrementInfo_l:AngleIncrementInfo = AngleIncrementInfo(rotationAnimationInterface_l.getAngleInfoP().getAngleIncrementInfo())
            Local rotationAnimationInterfaceCompositeInterface_l:RotationAnimationInterfaceCompositeInterface = RotationAnimationInterfaceCompositeInterface(Self.getOwnerLayerInterface())
            rotationAnimationInterfaceCompositeInterface_l.setFrame(angleIncrementInfo_l.RIGHT_FRAME.intValue())
        ElseIf Self.currentRelativeAngle = 180 Then
            Local rotationAnimationInterface_l:RotationAnimationInterface = jcast_LurchRotationAI_rotationanimationinterface(Self.rotationAnimationInterface_LurchRotationAI)
            Local angleIncrementInfo_l:AngleIncrementInfo = AngleIncrementInfo(rotationAnimationInterface_l.getAngleInfoP().getAngleIncrementInfo())
            Local rotationAnimationInterfaceCompositeInterface_l:RotationAnimationInterfaceCompositeInterface = RotationAnimationInterfaceCompositeInterface(Self.getOwnerLayerInterface())
            rotationAnimationInterfaceCompositeInterface_l.setFrame(angleIncrementInfo_l.LEFT_FRAME.intValue())
        End If
    End Method
End Type

Type LurchRotationAI_S
    Global jinst:LurchRotationAI_S

    Function jc:LurchRotationAI_S()
        If jinst = Null Then
            jinst = New LurchRotationAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_LurchRotationAI_rotationanimationinterface:RotationAnimationInterface(o:Object)
    Return RotationAnimationInterface(o)
End Function

