' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI AllBinaryLayer GameInput Canvas AllBinaryLayerManager Exception

Type SpinnerAI Extends BasicAI
    Field isEven_SpinnerAI:Int
    Field direction_SpinnerAI:Int[]
    

    Method jinit_SpinnerAI:SpinnerAI(direction:Int[], ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.direction_SpinnerAI = direction
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.isEven_SpinnerAI Then
            Super.processKeyAI(Self.direction_SpinnerAI[0])
            Self.isEven_SpinnerAI = False
        Else
            Super.processKeyAI(Canvas_S.jc().KEY_NUM1)
            Self.isEven_SpinnerAI = True
        End If
    End Method
End Type

Type SpinnerAI_S
    Global jinst:SpinnerAI_S

    Function jc:SpinnerAI_S()
        If jinst = Null Then
            jinst = New SpinnerAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

