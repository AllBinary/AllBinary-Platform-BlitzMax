' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI AllBinaryLayer GameInput DisplayInfoSingleton AllBinaryLayerManager Exception

Type ScrollOverAtHalfAI Extends BasicAI
    

    Method jinit_ScrollOverAtHalfAI:ScrollOverAtHalfAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local x:Int = ownerLayerInterface.getXP()
        Local y:Int = ownerLayerInterface.getYP()
        Local halfWidth:Int = ownerLayerInterface.getHalfWidth()
        Local halfHeight:Int = ownerLayerInterface.getHalfHeight()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        If x > (displayInfo.getLastWidth() - halfWidth) Then
            ownerLayerInterface.setPosition(halfWidth + 1, y, ownerLayerInterface.getZP())
        End If
        If y > (displayInfo.getLastHeight() - halfHeight) Then
            ownerLayerInterface.setPosition(x, halfHeight + 1, ownerLayerInterface.getZP())
        End If
        If x < -halfWidth Then
            Local jhaN71345:Int = displayInfo.getLastWidth() - halfWidth; ownerLayerInterface.setPosition(jhaN71345, y, ownerLayerInterface.getZP())
        End If
        If y < -halfHeight Then
            Local jhaN71466:Int = displayInfo.getLastHeight() - halfHeight; ownerLayerInterface.setPosition(x, jhaN71466, ownerLayerInterface.getZP())
        End If
    End Method
End Type

Type ScrollOverAtHalfAI_S
    Global jinst:ScrollOverAtHalfAI_S

    Function jc:ScrollOverAtHalfAI_S()
        If jinst = Null Then
            jinst = New ScrollOverAtHalfAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

