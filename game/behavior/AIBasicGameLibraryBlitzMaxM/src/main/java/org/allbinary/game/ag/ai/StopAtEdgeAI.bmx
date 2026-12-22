' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI AllBinaryLayer GameInput VelocityInterfaceCompositeInterface BasicVelocityProperties DisplayInfoSingleton AllBinaryLayerManager Exception

Type StopAtEdgeAI Extends BasicAI
    

    Method jinit_StopAtEdgeAI:StopAtEdgeAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local velocityInterfaceCompositeInterface_l:VelocityInterfaceCompositeInterface = (VelocityInterfaceCompositeInterface(ownerLayerInterface))
        Local velocityProperties:BasicVelocityProperties = velocityInterfaceCompositeInterface_l.getVelocityProperties()
        Local x:Int = ownerLayerInterface.getXP()
        Local y:Int = ownerLayerInterface.getYP()
        Local x2:Int = ownerLayerInterface.getX2()
        Local y2:Int = ownerLayerInterface.getY2()
        Local width:Int = ownerLayerInterface.getWidth()
        Local height:Int = ownerLayerInterface.getHeight()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        If (x2 + velocityProperties.getVelocityXBasicDecimalP().getScaled()) > displayInfo.getLastWidth() Then
            Local jhaN71948:Int = displayInfo.getLastWidth() - width; ownerLayerInterface.setPosition(jhaN71948, y, ownerLayerInterface.getZP())
            velocityProperties.getVelocityYBasicDecimalP().setint(0)
        End If
        If (y2 + velocityProperties.getVelocityYBasicDecimalP().getScaled()) > displayInfo.getLastHeight() Then
            Local jhaN72140:Int = displayInfo.getLastHeight() - height; ownerLayerInterface.setPosition(x, jhaN72140, ownerLayerInterface.getZP())
            velocityProperties.getVelocityXBasicDecimalP().setint(0)
        End If
        If (x + velocityProperties.getVelocityXBasicDecimalP().getScaled()) < 0 Then
            ownerLayerInterface.setPosition(0, y, ownerLayerInterface.getZP())
            velocityProperties.getVelocityYBasicDecimalP().setint(0)
        End If
        If (y + velocityProperties.getVelocityYBasicDecimalP().getScaled()) < 0 Then
            ownerLayerInterface.setPosition(x, 0, ownerLayerInterface.getZP())
            velocityProperties.getVelocityXBasicDecimalP().setint(0)
        End If
    End Method
End Type

Type StopAtEdgeAI_S
    Global jinst:StopAtEdgeAI_S

    Function jc:StopAtEdgeAI_S()
        If jinst = Null Then
            jinst = New StopAtEdgeAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

