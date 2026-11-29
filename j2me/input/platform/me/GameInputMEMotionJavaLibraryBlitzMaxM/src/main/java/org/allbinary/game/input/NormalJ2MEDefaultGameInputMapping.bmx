' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PersistentInputMapping GamePersistanceStrings InputToGameKeyMapping GameKeyFactory

Type NormalJ2MEDefaultGameInputMapping Extends PersistentInputMapping
    

    Method jinit_NormalJ2MEDefaultGameInputMapping:NormalJ2MEDefaultGameInputMapping()
        Self.jinit_PersistentInputMapping(GamePersistanceStrings_S.getInstance().DEFAULT_INPUT_MAPPING_RECORD_ID)
        Local inputToGameKeyMapping_l:InputToGameKeyMapping = Self.getInputMapping()
        Local gameKeyFactory_l:GameKeyFactory = GameKeyFactory_S.getInstance()
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, gameKeyFactory_l.KEY_NUM2)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, gameKeyFactory_l.KEY_NUM4)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, gameKeyFactory_l.KEY_NUM6)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, gameKeyFactory_l.KEY_NUM8)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, gameKeyFactory_l.GAME_A)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM3, gameKeyFactory_l.GAME_B)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM7, gameKeyFactory_l.GAME_C)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM9, gameKeyFactory_l.GAME_D)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEVEL_DOWN, gameKeyFactory_l.LEVEL_DOWN)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEVEL_UP, gameKeyFactory_l.LEVEL_UP)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, gameKeyFactory_l.UP)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, gameKeyFactory_l.DOWN)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, gameKeyFactory_l.LEFT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, gameKeyFactory_l.RIGHT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_POUND, gameKeyFactory_l.KEY_POUND)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_STAR, gameKeyFactory_l.KEY_STAR)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, gameKeyFactory_l.KEY_NUM1)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM3, gameKeyFactory_l.KEY_NUM3)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM5, gameKeyFactory_l.KEY_NUM5)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM7, gameKeyFactory_l.KEY_NUM7)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM9, gameKeyFactory_l.KEY_NUM9)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM0, gameKeyFactory_l.KEY_NUM0)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, gameKeyFactory_l.FIRE)
        Return Self
    End Method
End Type

Type NormalJ2MEDefaultGameInputMapping_S
    Global jinst:NormalJ2MEDefaultGameInputMapping_S

    Function jc:NormalJ2MEDefaultGameInputMapping_S()
        If jinst = Null Then
            jinst = New NormalJ2MEDefaultGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

