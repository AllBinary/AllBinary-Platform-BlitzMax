' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI ArtificialIntelligenceTransitionInterface CircularIndexUtil JInteger IndexedAnimation BasicVelocityProperties VelocityInterface RotationAnimationInterfaceCompositeInterface VelocityInterfaceCompositeInterface RotationAnimationInterface AngleIncrementInfo AllBinaryLayer GameInput DisplayInfoSingleton Canvas AllBinaryLayerManager Exception ArtificialIntelligence

Type HorizontaRotationManeuverAI Extends BasicAI Implements ArtificialIntelligenceTransitionInterface
    Field circularIndexUtil_HorizontaRotationManeuverAI_t:CircularIndexUtil
    Field currentSpeedDivisor_HorizontaRotationManeuverAI:Int
    Field rotationAnimationInterface_HorizontaRotationManeuverAI:IndexedAnimation
    Field baseVelocityInterface_HorizontaRotationManeuverAI:BasicVelocityProperties
    Field velocityInterface_HorizontaRotationManeuverAI_t:VelocityInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HorizontaRotationManeuverAI()
        Self.circularIndexUtil_HorizontaRotationManeuverAI_t = CircularIndexUtil_S.createInstanceAt(10, JInteger_S.jc().MAX_VALUE)
        Self.currentSpeedDivisor_HorizontaRotationManeuverAI = 5
    End Method
    

    Method jinit_HorizontaRotationManeuverAI:HorizontaRotationManeuverAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_HorizontaRotationManeuverAI()
        Local rotationAnimationInterfaceCompositeInterface_l:RotationAnimationInterfaceCompositeInterface = RotationAnimationInterfaceCompositeInterface(Self.getOwnerLayerInterface())
        Self.rotationAnimationInterface_HorizontaRotationManeuverAI = rotationAnimationInterfaceCompositeInterface_l.getRotationAnimationInterface()
        Local velocityInterfaceCompositeInterface_l:VelocityInterfaceCompositeInterface = VelocityInterfaceCompositeInterface(Self.getOwnerLayerInterface())
        Self.baseVelocityInterface_HorizontaRotationManeuverAI = velocityInterfaceCompositeInterface_l.getVelocityProperties()
        Self.velocityInterface_HorizontaRotationManeuverAI_t = jcast_HorizontaRotationManeuverAI_velocityinterface(Self.baseVelocityInterface_HorizontaRotationManeuverAI)
        Local rotationAnimationInterface_l:RotationAnimationInterface = jcast_HorizontaRotationManeuverAI_rotationanimationinterface(Self.rotationAnimationInterface_HorizontaRotationManeuverAI)
        Local angleIncrementInfo_l:AngleIncrementInfo = AngleIncrementInfo(rotationAnimationInterface_l.getAngleInfoP().getAngleIncrementInfo())
        rotationAnimationInterfaceCompositeInterface_l.setFrame(angleIncrementInfo_l.RIGHT_FRAME.intValue())
        Return Self
    End Method
    

    Method transition()
        Local rotationAnimationInterface_l:RotationAnimationInterface = jcast_HorizontaRotationManeuverAI_rotationanimationinterface(Self.rotationAnimationInterface_HorizontaRotationManeuverAI)
        Local angleIncrementInfo_l:AngleIncrementInfo = AngleIncrementInfo(rotationAnimationInterface_l.getAngleInfoP().getAngleIncrementInfo())
        Local rotationAnimationInterfaceCompositeInterface_l:RotationAnimationInterfaceCompositeInterface = RotationAnimationInterfaceCompositeInterface(Self.getOwnerLayerInterface())
        rotationAnimationInterfaceCompositeInterface_l.setFrame(angleIncrementInfo_l.RIGHT_FRAME.intValue())
        Local allbinaryLayer_l:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local jhaN79846:Int = allbinaryLayer_l.getXP(); allbinaryLayer_l.setPosition(jhaN79846, 1, allbinaryLayer_l.getZP())
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local rotationAnimationInterface_l:RotationAnimationInterface = (jcast_HorizontaRotationManeuverAI_rotationanimationinterface(Self.rotationAnimationInterface_HorizontaRotationManeuverAI))
        Local angleIncrementInfo_l:AngleIncrementInfo = AngleIncrementInfo(rotationAnimationInterface_l.getAngleInfoP().getAngleIncrementInfo())
        Local frame:Int = Self.rotationAnimationInterface_HorizontaRotationManeuverAI.getFrame()
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        If ((ownerLayerInterface.getXP() - ownerLayerInterface.getWidth()) <= 0) And (frame = angleIncrementInfo_l.LEFT_FRAME.intValue()) Then
            Self.reverse()
            Self.drop()
        End If
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        If ((ownerLayerInterface.getX2() + ownerLayerInterface.getWidth()) > displayInfo.getLastWidth()) And (frame = angleIncrementInfo_l.RIGHT_FRAME.intValue()) Then
            Self.reverse()
            Self.accelerate()
            Self.drop()
        End If
        Local index:Int = Self.circularIndexUtil_HorizontaRotationManeuverAI_t.getIndex()
        If ((index Mod JR.nzI(Self.currentSpeedDivisor_HorizontaRotationManeuverAI)) = 0) And ((index Mod 2) = 0) Then
            Super.processKeyAI(Canvas_S.jc().UP)
            Self.velocityInterface_HorizontaRotationManeuverAI_t.limitMaxXYVelocity(Self.velocityInterface_HorizontaRotationManeuverAI_t.getMaxForwardVelocity() / JR.nzI(Self.currentSpeedDivisor_HorizontaRotationManeuverAI))
        End If
        Self.circularIndexUtil_HorizontaRotationManeuverAI_t.next_()
        If frame = angleIncrementInfo_l.LEFT_FRAME.intValue() Then
            Super.processKeyAI(Canvas_S.jc().KEY_NUM0)
        ElseIf frame = angleIncrementInfo_l.RIGHT_FRAME.intValue() Then
            Super.processKeyAI(Canvas_S.jc().KEY_POUND)
        End If
    End Method
    

    Method reverse()
        Local rotationAnimationInterface_l:RotationAnimationInterface = jcast_HorizontaRotationManeuverAI_rotationanimationinterface(Self.rotationAnimationInterface_HorizontaRotationManeuverAI)
        Local angleIncrementInfo_l:AngleIncrementInfo = AngleIncrementInfo(rotationAnimationInterface_l.getAngleInfoP().getAngleIncrementInfo())
        Local frame:Int = Self.rotationAnimationInterface_HorizontaRotationManeuverAI.getFrame()
        If frame = angleIncrementInfo_l.LEFT_FRAME.intValue() Then
            Local rotationAnimationInterfaceCompositeInterface_l:RotationAnimationInterfaceCompositeInterface = RotationAnimationInterfaceCompositeInterface(Self.getOwnerLayerInterface())
            rotationAnimationInterfaceCompositeInterface_l.setFrame(angleIncrementInfo_l.RIGHT_FRAME.intValue())
            Self.baseVelocityInterface_HorizontaRotationManeuverAI.zero()
        ElseIf frame = angleIncrementInfo_l.RIGHT_FRAME.intValue() Then
            Local rotationAnimationInterfaceCompositeInterface_l:RotationAnimationInterfaceCompositeInterface = RotationAnimationInterfaceCompositeInterface(Self.getOwnerLayerInterface())
            rotationAnimationInterfaceCompositeInterface_l.setFrame(angleIncrementInfo_l.LEFT_FRAME.intValue())
            Self.baseVelocityInterface_HorizontaRotationManeuverAI.zero()
        End If
    End Method
    

    Method accelerate()
        If Self.currentSpeedDivisor_HorizontaRotationManeuverAI > 1 Then
            Self.currentSpeedDivisor_HorizontaRotationManeuverAI :- 1
        End If
    End Method
    

    Method drop()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local y:Int = ownerLayerInterface.getYP()
        If (ownerLayerInterface.getY2() + ownerLayerInterface.getHeight()) > displayInfo.getLastHeight() Then
            y = 0
        Else
            y :+ ownerLayerInterface.getHeight() + 1
        End If
        Local jhaN81877:Int = ownerLayerInterface.getXP(); ownerLayerInterface.setPosition(jhaN81877, y, ownerLayerInterface.getZP())
    End Method
    

    Method getId:Int()
        Return ArtificialIntelligence_S.jc().AI_ID
    End Method
End Type

Type HorizontaRotationManeuverAI_S
    Global jinst:HorizontaRotationManeuverAI_S

    Function jc:HorizontaRotationManeuverAI_S()
        If jinst = Null Then
            jinst = New HorizontaRotationManeuverAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_HorizontaRotationManeuverAI_velocityinterface:VelocityInterface(o:Object)
    Return VelocityInterface(o)
End Function

Function jcast_HorizontaRotationManeuverAI_rotationanimationinterface:RotationAnimationInterface(o:Object)
    Return RotationAnimationInterface(o)
End Function

