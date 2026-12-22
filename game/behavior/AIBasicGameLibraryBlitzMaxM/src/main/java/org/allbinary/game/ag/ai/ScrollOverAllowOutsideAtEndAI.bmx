' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI AllBinaryLayer GameInput DisplayInfoSingleton AllBinaryLayerManager Exception

Type ScrollOverAllowOutsideAtEndAI Extends BasicAI
    

    Method jinit_ScrollOverAllowOutsideAtEndAI:ScrollOverAllowOutsideAtEndAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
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
            ownerLayerInterface.setPosition(-width, y, ownerLayerInterface.getZP())
        End If
        If y > displayInfo.getLastHeight() Then
            ownerLayerInterface.setPosition(x, -height, ownerLayerInterface.getZP())
        End If
        If x < -width Then
            Local jhaN71319:Int = displayInfo.getLastWidth() + width; ownerLayerInterface.setPosition(jhaN71319, y, ownerLayerInterface.getZP())
        End If
        If y < -height Then
            Local jhaN71440:Int = displayInfo.getLastHeight() + height; ownerLayerInterface.setPosition(x, jhaN71440, ownerLayerInterface.getZP())
        End If
    End Method
End Type

Type ScrollOverAllowOutsideAtEndAI_S
    Global jinst:ScrollOverAllowOutsideAtEndAI_S

    Function jc:ScrollOverAllowOutsideAtEndAI_S()
        If jinst = Null Then
            jinst = New ScrollOverAllowOutsideAtEndAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

