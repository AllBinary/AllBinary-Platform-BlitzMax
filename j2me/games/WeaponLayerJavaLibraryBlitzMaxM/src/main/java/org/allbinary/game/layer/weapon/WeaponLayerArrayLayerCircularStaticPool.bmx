' Generated Code Do Not Modify
' package org.allbinary.game.layer.weapon
' juses CircularIndexUtil WeaponLayer RuntimeException Exception

Type WeaponLayerArrayLayerCircularStaticPool Extends JObject
    Field MAX_WeaponLayerArrayLayerCircularStaticPool:Int
    Field circularIndexUtil_WeaponLayerArrayLayerCircularStaticPool_t:CircularIndexUtil
    Field WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool:WeaponLayer[][]
    Field TWO_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool:WeaponLayer[][]
    Field THREE_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool:WeaponLayer[][]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WeaponLayerArrayLayerCircularStaticPool()
        Self.MAX_WeaponLayerArrayLayerCircularStaticPool = 5
        Self.circularIndexUtil_WeaponLayerArrayLayerCircularStaticPool_t = CircularIndexUtil_S.createInstance(Self.MAX_WeaponLayerArrayLayerCircularStaticPool)
        Self.WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool = New WeaponLayer[][Self.MAX_WeaponLayerArrayLayerCircularStaticPool * 2]
        Self.TWO_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool = New WeaponLayer[][Self.MAX_WeaponLayerArrayLayerCircularStaticPool]
        Self.THREE_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool = New WeaponLayer[][Self.MAX_WeaponLayerArrayLayerCircularStaticPool]
    End Method

    Method jinit_WeaponLayerArrayLayerCircularStaticPool:WeaponLayerArrayLayerCircularStaticPool()
        Self.jfields_WeaponLayerArrayLayerCircularStaticPool()
        Return Self
    End Method
    

    Method init()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.MAX_WeaponLayerArrayLayerCircularStaticPool
            Self.WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool[index] = New WeaponLayer[1]
            Self.TWO_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool[index] = New WeaponLayer[2]
            Self.THREE_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool[index] = New WeaponLayer[3]
                index :+ 1
            Wend
        End If
        Self.WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool = Self.WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool
        Self.TWO_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool = Self.TWO_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool
        Self.THREE_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool = Self.THREE_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool
    End Method
    

    Method getWeaponLayerArrays:WeaponLayer[][](size:Int)
        If size = 1 Then
            Return Self.WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool
        ElseIf size = 2 Then
            Return Self.TWO_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool
        ElseIf size = 3 Then
            Return Self.THREE_WEAPONLAYER_ARRAY_WeaponLayerArrayLayerCircularStaticPool
        End If
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getInstanceArray:WeaponLayer[](size:Int)
        Local weaponLayerArray:WeaponLayer[] = WeaponLayer[](JR.agetO(Self.getWeaponLayerArrays(size), Self.circularIndexUtil_WeaponLayerArrayLayerCircularStaticPool_t.getIndex()))
        Self.circularIndexUtil_WeaponLayerArrayLayerCircularStaticPool_t.next_()
        Return weaponLayerArray
    End Method
End Type

Type WeaponLayerArrayLayerCircularStaticPool_S
    Global jinst:WeaponLayerArrayLayerCircularStaticPool_S
    Field instance:WeaponLayerArrayLayerCircularStaticPool

    Function jc:WeaponLayerArrayLayerCircularStaticPool_S()
        If jinst = Null Then
            jinst = New WeaponLayerArrayLayerCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WeaponLayerArrayLayerCircularStaticPool.jinit_WeaponLayerArrayLayerCircularStaticPool()
    End Method
    

    Function getInstance:WeaponLayerArrayLayerCircularStaticPool()
        Return WeaponLayerArrayLayerCircularStaticPool_S.jc().instance
    End Function
End Type

