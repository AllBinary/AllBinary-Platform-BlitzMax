' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI BasicVelocityProperties VelocityInterfaceCompositeInterface AllBinaryLayer GameInput Exception BasicDecimal AllBinaryLayerManager

Type UpDownVectorAI Extends BasicAI
    Field velocityInterface_UpDownVectorAI:BasicVelocityProperties
    Field index_UpDownVectorAI:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpDownVectorAI()
        Self.index_UpDownVectorAI = 0
    End Method
    

    Method jinit_UpDownVectorAI:UpDownVectorAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_UpDownVectorAI()
        Local velocityInterfaceCompositeInterface_l:VelocityInterfaceCompositeInterface = VelocityInterfaceCompositeInterface(Self.getOwnerLayerInterface())
        Self.velocityInterface_UpDownVectorAI = velocityInterfaceCompositeInterface_l.getVelocityProperties()
        Self.velocityInterface_UpDownVectorAI.getVelocityYBasicDecimalP().setint(0)
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local y:Int = Self.getOwnerLayerInterface().getHeight() * 270
        If Self.index_UpDownVectorAI < 5 Then
            Local basicDecimal_l:BasicDecimal = Self.velocityInterface_UpDownVectorAI.getVelocityYBasicDecimalP()
            basicDecimal_l.setint(0)
            basicDecimal_l.addint(y)
            Self.index_UpDownVectorAI :+ 1
        ElseIf Self.index_UpDownVectorAI < 10 Then
            Local basicDecimal_l:BasicDecimal = Self.velocityInterface_UpDownVectorAI.getVelocityYBasicDecimalP()
            basicDecimal_l.setint(0)
            basicDecimal_l.subtractint(y)
            Self.index_UpDownVectorAI :+ 1
        Else
            Self.index_UpDownVectorAI = 0
            Self.processAI(allBinaryLayerManager_l)
        End If
    End Method
End Type

Type UpDownVectorAI_S
    Global jinst:UpDownVectorAI_S

    Function jc:UpDownVectorAI_S()
        If jinst = Null Then
            jinst = New UpDownVectorAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

