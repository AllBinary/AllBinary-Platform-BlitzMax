' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI JInteger HashtableUtil ABHashtable AllBinaryLayer GameInput AllBinaryLayerManager Exception

Type KeyPressesAI Extends BasicAI
    Field on_KeyPressesAI:Int
    Field keys:JInteger[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeyPressesAI()
        Self.on_KeyPressesAI = True
    End Method
    

    Method jinit_KeyPressesAI:KeyPressesAI(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_KeyPressesAI()
        Self.keys = New JInteger[hashtable.size()]
        Local objectArray:Object[] = HashtableUtil_S.getInstance().getKeysAsArray(hashtable)
        Local size:Int = objectArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.keys[index] = JInteger(hashtable.get(objectArray[index]))
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.on_KeyPressesAI Then
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < Self.keys.Length
                Super.processKeyAI(Self.keys[index].intValue())
                    index :+ 1
                Wend
            End If
        End If
    End Method
    

    Method toggle()
        If Self.isOn() Then
            Self.setOn(False)
        Else
            Self.setOn(True)
        End If
    End Method
    

    Method disable()
        Self.setOn(False)
    End Method
    

    Method enable()
        Self.setOn(True)
    End Method
    

    Method setOn(on:Int)
        Self.on_KeyPressesAI = on
    End Method
    

    Method isOn:Int()
        Return Self.on_KeyPressesAI
    End Method
End Type

Type KeyPressesAI_S
    Global jinst:KeyPressesAI_S

    Function jc:KeyPressesAI_S()
        If jinst = Null Then
            jinst = New KeyPressesAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

