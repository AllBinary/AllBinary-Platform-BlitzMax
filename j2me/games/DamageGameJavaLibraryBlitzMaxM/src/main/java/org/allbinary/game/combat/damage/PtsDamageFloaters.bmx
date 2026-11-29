' Generated Code Do Not Modify
' package org.allbinary.game.combat.damage
' juses DamageFloaters BasicColorSetUtil AllBinaryLayer CircularIndexUtil PrimitiveLongUtil BasicColorArrayIndexer BasicColor BasicColorFactory CharArrayFactory MyRandomFactory ViewPositionBase Graphics

Type PtsDamageFloaters Extends DamageFloaters
    Field basicSetColorUtil:BasicColorSetUtil
    Field layerInterface_PtsDamageFloaters:AllBinaryLayer
    Field lastDamage_PtsDamageFloaters:Int[]
    Field lastDamageString_PtsDamageFloaters:Int[][]
    Field lastDamageStringSizeArray_PtsDamageFloaters:Int[]
    Field circularIndexUtil_PtsDamageFloaters_t:CircularIndexUtil
    Field primitiveLongUtil_PtsDamageFloaters_t:PrimitiveLongUtil
    Field myRandomFactory_PtsDamageFloaters_t:MyRandomFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PtsDamageFloaters()
        Self.basicSetColorUtil = BasicColorSetUtil_S.getInstance()
        Self.lastDamage_PtsDamageFloaters = New Int[5]
        Self.lastDamageString_PtsDamageFloaters = JR.jnewArray2_Int(5, 0)
        Self.lastDamageStringSizeArray_PtsDamageFloaters = New Int[5]
        Self.circularIndexUtil_PtsDamageFloaters_t = CircularIndexUtil_S.createInstance(5)
        Self.myRandomFactory_PtsDamageFloaters_t = MyRandomFactory_S.getInstance()
    End Method
    

    Method jinit_PtsDamageFloaters:PtsDamageFloaters(layerInterface:AllBinaryLayer)
        Self.jinit_DamageFloaters()
        Self.jfields_PtsDamageFloaters()
        Self.primitiveLongUtil_PtsDamageFloaters_t = PrimitiveLongUtil_S.createPowerOfTen(100000)
        Self.layerInterface_PtsDamageFloaters = layerInterface
        Local CHAR_ARRAY:Int[] = CharArrayFactory_S.getInstance().getZeroCharArray()
        If 1 Then
            Local index:Int = Self.lastDamageString_PtsDamageFloaters.Length - 1
            #jl1
            While index >= 0
            Self.lastDamageString_PtsDamageFloaters[index] = CHAR_ARRAY
                index :- 1
            Wend
        End If
        Return Self
    End Method
    

    Method add(damage:Int)
        Local index:Int = Self.circularIndexUtil_PtsDamageFloaters_t.getIndex()
        Self.lastDamage_PtsDamageFloaters[index] = damage
        Self.lastDamageString_PtsDamageFloaters[index] = Self.primitiveLongUtil_PtsDamageFloaters_t.getCharArray(Self.lastDamage_PtsDamageFloaters[index])
        Self.lastDamageStringSizeArray_PtsDamageFloaters[index] = Self.primitiveLongUtil_PtsDamageFloaters_t.getCurrentTotalDigits()
        Self.circularIndexUtil_PtsDamageFloaters_t.next_()
    End Method
    

    Method paint(graphics_l:Graphics)
        Local viewPosition:ViewPositionBase = Self.layerInterface_PtsDamageFloaters.getViewPosition()
        Local x:Int = viewPosition.getX()
        Local y:Int = viewPosition.getY()
        If 1 Then
            Local index:Int = Self.lastDamage_PtsDamageFloaters.Length - 1
            #jl2
            While index >= 0
            If Self.lastDamage_PtsDamageFloaters[index] <> 0 Then
                Local delta:Int = 10 * (index + 2)
                Self.basicSetColorUtil.setBasicColorP(graphics_l, PtsDamageFloaters_S.jc().basicColorArrayIndexer_t.get())
                graphics_l.drawChars(Self.lastDamageString_PtsDamageFloaters[index], 0, Self.lastDamageStringSizeArray_PtsDamageFloaters[index], x - Self.myRandomFactory_PtsDamageFloaters_t.getNextInt(delta), y - delta, 0)
                PtsDamageFloaters_S.jc().basicColorArrayIndexer_t.next_()
            End If
            Self.lastDamage_PtsDamageFloaters[index] = 0
                index :- 1
            Wend
        End If
    End Method
End Type

Type PtsDamageFloaters_S
    Global jinst:PtsDamageFloaters_S
    Field basicColorArrayIndexer_t:BasicColorArrayIndexer

    Function jc:PtsDamageFloaters_S()
        If jinst = Null Then
            jinst = New PtsDamageFloaters_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.basicColorArrayIndexer_t = New BasicColorArrayIndexer.jinit_BasicColorArrayIndexer([BasicColor(BasicColorFactory_S.getInstance().WHITE), BasicColor(BasicColorFactory_S.getInstance().RED), BasicColor(BasicColorFactory_S.getInstance().YELLOW), BasicColor(BasicColorFactory_S.getInstance().BLUE)])
    End Method
End Type

