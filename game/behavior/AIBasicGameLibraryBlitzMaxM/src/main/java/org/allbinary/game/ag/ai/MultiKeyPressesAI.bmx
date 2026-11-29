' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses KeyPressesAI TimeDelayHelper GameTickTimeDelayHelperFactory GameTickTimeDelayHelper ABHashtable AllBinaryLayer GameInput Exception AllBinaryLayerManager JInteger

Type MultiKeyPressesAI Extends KeyPressesAI
    Field toggleTimeHelper_MultiKeyPressesAI:TimeDelayHelper
    Field gameTickTimeDelayHelper_MultiKeyPressesAI_t:GameTickTimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MultiKeyPressesAI()
        Self.toggleTimeHelper_MultiKeyPressesAI = New TimeDelayHelper.jinit_TimeDelayHelper(600)
        Self.gameTickTimeDelayHelper_MultiKeyPressesAI_t = GameTickTimeDelayHelperFactory_S.getInstance()
    End Method
    

    Method jinit_MultiKeyPressesAI:MultiKeyPressesAI(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_KeyPressesAI(hashtable, ownerLayerInterface, gameInput_l)
        Self.jfields_MultiKeyPressesAI()
        Self.update()
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
    End Method
    

    Method update()
        Local gameInput_l:GameInput = Self.getGameInput()
        Local keys:JInteger[] = Self.keys
        Local size:Int = keys.Length
        If Self.isOn() Then
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                Local key:Int = keys[index].intValue()
                If key <> -1 Then
                    gameInput_l.add(Self.gameKeyEventFactory_t.getInstanceForKey(Self, key))
                End If
                    index :+ 1
                Wend
            End If
        Else
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local key:Int = keys[index].intValue()
                If key <> -1 Then
                    gameInput_l.addForRemoval(Self.gameKeyEventFactory_t.getInstanceForKey(Self, key))
                End If
                    index :+ 1
                Wend
            End If
        End If
    End Method
    

    Method toggle()
        If Self.toggleTimeHelper_MultiKeyPressesAI.isTime(Self.gameTickTimeDelayHelper_MultiKeyPressesAI_t.startTime) Then
            Super.toggle()
            Self.update()
        End If
    End Method
    

    Method disable()
        If Self.toggleTimeHelper_MultiKeyPressesAI.isTime(Self.gameTickTimeDelayHelper_MultiKeyPressesAI_t.startTime) Then
            Super.disable()
            Self.update()
        End If
    End Method
    

    Method enable()
        If Self.toggleTimeHelper_MultiKeyPressesAI.isTime(Self.gameTickTimeDelayHelper_MultiKeyPressesAI_t.startTime) Then
            Super.enable()
            Self.update()
        End If
    End Method
End Type

Type MultiKeyPressesAI_S
    Global jinst:MultiKeyPressesAI_S

    Function jc:MultiKeyPressesAI_S()
        If jinst = Null Then
            jinst = New MultiKeyPressesAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

