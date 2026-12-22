' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI AllBinaryLayer GameInput DisplayInfoSingleton AllBinaryLayerManager Exception

Type ScrollOverAtEndAI Extends BasicAI
    

    Method jinit_ScrollOverAtEndAI:ScrollOverAtEndAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local x:Int = ownerLayerInterface.getXP()
        Local y:Int = ownerLayerInterface.getYP()
        Local width:Int = ownerLayerInterface.getWidth()
        Local height:Int = ownerLayerInterface.getHeight()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        If x > displayInfo.getLastWidth() Then
            ownerLayerInterface.setPosition(0, y, ownerLayerInterface.getZP())
        End If
        If y > displayInfo.getLastHeight() Then
            ownerLayerInterface.setPosition(x, 0, ownerLayerInterface.getZP())
        End If
        If x < -width Then
            Local jhaN71301:Int = displayInfo.getLastWidth() - width; ownerLayerInterface.setPosition(jhaN71301, y, ownerLayerInterface.getZP())
        End If
        If y < -height Then
            Local jhaN71422:Int = displayInfo.getLastHeight() - height; ownerLayerInterface.setPosition(x, jhaN71422, ownerLayerInterface.getZP())
        End If
    End Method
End Type

Type ScrollOverAtEndAI_S
    Global jinst:ScrollOverAtEndAI_S

    Function jc:ScrollOverAtEndAI_S()
        If jinst = Null Then
            jinst = New ScrollOverAtEndAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

