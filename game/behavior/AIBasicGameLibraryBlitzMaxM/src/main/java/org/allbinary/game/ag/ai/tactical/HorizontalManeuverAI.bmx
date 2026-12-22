' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.tactical
' juses BasicAI AllBinaryLayer GameInput DisplayInfoSingleton Canvas AllBinaryLayerManager Exception

Type HorizontalManeuverAI Extends BasicAI
    Field currentRelativeAngle:Int
    Field currentSpeed_HorizontalManeuverAI:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HorizontalManeuverAI()
        Self.currentRelativeAngle = 0
    End Method
    

    Method jinit_HorizontalManeuverAI:HorizontalManeuverAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_HorizontalManeuverAI()
        Self.currentSpeed_HorizontalManeuverAI = 5
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local x:Int = ownerLayerInterface.getXP()
        If (ownerLayerInterface.getXP() - Self.currentSpeed_HorizontalManeuverAI) <= 0 Then
            Self.reverse()
            Self.drop()
        End If
        If (ownerLayerInterface.getX2() + Self.currentSpeed_HorizontalManeuverAI) > DisplayInfoSingleton_S.getInstance().getLastWidth() Then
            Self.reverse()
            Self.accelerate()
            Self.drop()
        End If
        If Self.currentRelativeAngle = 0 Then
            x :+ Self.currentSpeed_HorizontalManeuverAI
        ElseIf Self.currentRelativeAngle = 180 Then
            x :- Self.currentSpeed_HorizontalManeuverAI
        End If
        Local jhaN77584:Int = ownerLayerInterface.getYP(); ownerLayerInterface.setPosition(x, jhaN77584, ownerLayerInterface.getZP())
        If Self.currentRelativeAngle = 0 Then
            Super.processKeyAI(Canvas_S.jc().KEY_NUM0)
        ElseIf Self.currentRelativeAngle = 180 Then
            Super.processKeyAI(Canvas_S.jc().KEY_POUND)
        End If
    End Method
    

    Method reverse()
        If Self.currentRelativeAngle = 180 Then
            Self.currentRelativeAngle = 0
        ElseIf Self.currentRelativeAngle = 0 Then
            Self.currentRelativeAngle = 180
        End If
    End Method
    

    Method accelerate()
        If Self.currentSpeed_HorizontalManeuverAI < 20 Then
            Self.currentSpeed_HorizontalManeuverAI :+ 1
        End If
    End Method
    

    Method drop()
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local y:Int = ownerLayerInterface.getYP()
        If (ownerLayerInterface.getY2() + ownerLayerInterface.getHeight()) > DisplayInfoSingleton_S.getInstance().getLastHeight() Then
            y = 0
        Else
            y :+ ownerLayerInterface.getHeight() + 1
        End If
        Local jhaN78275:Int = ownerLayerInterface.getXP(); ownerLayerInterface.setPosition(jhaN78275, y, ownerLayerInterface.getZP())
    End Method
End Type

Type HorizontalManeuverAI_S
    Global jinst:HorizontalManeuverAI_S

    Function jc:HorizontalManeuverAI_S()
        If jinst = Null Then
            jinst = New HorizontalManeuverAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

