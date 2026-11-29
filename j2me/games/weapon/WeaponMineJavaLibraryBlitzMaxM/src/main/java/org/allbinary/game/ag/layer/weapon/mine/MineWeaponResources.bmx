' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.weapon.mine
' juses BasicGameResources NullUtil

Type MineWeaponResources Extends BasicGameResources
    Field DROP_TEXT_RESOURCE:String
    Field DROP_RESOURCE:String
    Field DROP_ICON_RESOURCE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MineWeaponResources()
        Self.DROP_TEXT_RESOURCE = "/mine_drop_text_20_by_20.png"
        Self.DROP_RESOURCE = "/mine_drop_20_by_20.png"
        Self.DROP_ICON_RESOURCE = "/mine_drop_icon_20_by_20.png"
    End Method
    

    Method jinit_MineWeaponResources:MineWeaponResources()
        Self.jinit_BasicGameResources()
        Self.jfields_MineWeaponResources()
        Local ROOT:String = "/mine"
        Local SMALL:String = "_20_by_20.png"
        Local MEDIUM:String = SMALL
        Local SIZE_FOUR:String = SMALL
        Local SIZE_FIVE:String = SMALL
        Local SIZE_SIX:String = SMALL
        Local SIZE:String[] = [String(SMALL), String(MEDIUM), String(SIZE_FOUR), String(SIZE_FIVE), String(SIZE_SIX)]
        Super.init(ROOT, SIZE)
        Return Self
    End Method
End Type

Type MineWeaponResources_S
    Global jinst:MineWeaponResources_S
    Field instance:Object

    Function jc:MineWeaponResources_S()
        If jinst = Null Then
            jinst = New MineWeaponResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:MineWeaponResources()
        If MineWeaponResources_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            MineWeaponResources_S.jc().instance = New MineWeaponResources.jinit_MineWeaponResources()
        End If
        Return MineWeaponResources(MineWeaponResources_S.jc().instance)
    End Function
End Type

