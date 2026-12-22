' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.tactical
' juses BasicAI AllBinaryLayer GameInput DisplayInfoSingleton Canvas AllBinaryLayerManager Exception

Type LurchAI Extends BasicAI
    Field currentRelativeAngle:Int
    Field currentSpeed_LurchAI:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LurchAI()
        Self.currentRelativeAngle = 0
    End Method
    

    Method jinit_LurchAI:LurchAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_LurchAI()
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.currentSpeed_LurchAI = -1 Then
            Self.currentSpeed_LurchAI = 5
        Else
            Self.currentSpeed_LurchAI = -1
        End If
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local x:Int = ownerLayerInterface.getXP()
        If (ownerLayerInterface.getXP() - Self.currentSpeed_LurchAI) <= 0 Then
            Self.reverse()
            Self.drop()
        End If
        If (ownerLayerInterface.getX2() + Self.currentSpeed_LurchAI) > DisplayInfoSingleton_S.getInstance().getLastWidth() Then
            Self.reverse()
            Self.accelerate()
            Self.drop()
        End If
        If Self.currentRelativeAngle = 0 Then
            x :+ Self.currentSpeed_LurchAI
        ElseIf Self.currentRelativeAngle = 180 Then
            x :- Self.currentSpeed_LurchAI
        End If
        Local jhaN77656:Int = ownerLayerInterface.getYP(); ownerLayerInterface.setPosition(x, jhaN77656, ownerLayerInterface.getZP())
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
        If Self.currentSpeed_LurchAI < 20 Then
            Self.currentSpeed_LurchAI :+ 1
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
        Local jhaN78343:Int = ownerLayerInterface.getXP(); ownerLayerInterface.setPosition(jhaN78343, y, ownerLayerInterface.getZP())
    End Method
End Type

Type LurchAI_S
    Global jinst:LurchAI_S

    Function jc:LurchAI_S()
        If jinst = Null Then
            jinst = New LurchAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

