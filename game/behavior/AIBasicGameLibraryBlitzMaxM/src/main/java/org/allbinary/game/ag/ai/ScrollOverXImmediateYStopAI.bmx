' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI AllBinaryLayer GameInput DisplayInfoSingleton AllBinaryLayerManager Exception

Type ScrollOverXImmediateYStopAI Extends BasicAI
    

    Method jinit_ScrollOverXImmediateYStopAI:ScrollOverXImmediateYStopAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local x:Int = ownerLayerInterface.getXP()
        Local y:Int = ownerLayerInterface.getYP()
        Local x2:Int = ownerLayerInterface.getX2()
        Local y2:Int = ownerLayerInterface.getY2()
        Local width:Int = ownerLayerInterface.getWidth()
        Local height:Int = ownerLayerInterface.getHeight()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        If x2 > displayInfo.getLastWidth() Then
            ownerLayerInterface.setPosition(0, y, ownerLayerInterface.getZP())
        End If
        If y2 > displayInfo.getLastHeight() Then
            Local jhaN71291:Int = displayInfo.getLastHeight() - height; ownerLayerInterface.setPosition(x, jhaN71291, ownerLayerInterface.getZP())
        End If
        If x < 0 Then
            Local jhaN71391:Int = displayInfo.getLastWidth() - width; ownerLayerInterface.setPosition(jhaN71391, y, ownerLayerInterface.getZP())
        End If
        If y < 0 Then
            ownerLayerInterface.setPosition(x, 0, ownerLayerInterface.getZP())
        End If
    End Method
End Type

Type ScrollOverXImmediateYStopAI_S
    Global jinst:ScrollOverXImmediateYStopAI_S

    Function jc:ScrollOverXImmediateYStopAI_S()
        If jinst = Null Then
            jinst = New ScrollOverXImmediateYStopAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

