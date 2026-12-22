' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses GameKeyFactory GameKey InputFactory Input

Type J2MEKeyFactory Extends JObject
    Field gameKeyFactory_J2MEKeyFactory_t:GameKeyFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_J2MEKeyFactory()
        Self.gameKeyFactory_J2MEKeyFactory_t = GameKeyFactory_S.getInstance()
    End Method
    

    Method jinit_J2MEKeyFactory:J2MEKeyFactory()
        Self.jfields_J2MEKeyFactory()
        Return Self
    End Method
    

    Method init()
        Local gameKeyArray:GameKey[] = [GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.DOWN), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.FIRE), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.GAME_A), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.GAME_B), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.GAME_C), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.GAME_D), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM0), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM1), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM2), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM3), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM4), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM5), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM6), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM7), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM8), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_NUM9), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_POUND), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.KEY_STAR), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.LEFT), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.LEVEL_DOWN), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.LEVEL_UP), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.NONE), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.RIGHT), GameKey(Self.gameKeyFactory_J2MEKeyFactory_t.UP)]
        Local inputFactory_l:InputFactory = InputFactory_S.getInstance()
        If 1 Then
            Local index:Int = gameKeyArray.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            inputFactory_l.add(gameKeyArray[index].getId(), gameKeyArray[index])
            Wend
        End If
    End Method
    

    Method isSubmission:Int(input_l:Input)
        If Object(input_l) = Object(Self.gameKeyFactory_J2MEKeyFactory_t.FIRE) Then
            Return True
        End If
        Return False
    End Method
    

    Method isDelete:Int(input_l:Input)
        If Object(input_l) = Object(Self.gameKeyFactory_J2MEKeyFactory_t.GAME_D) Then
            Return True
        End If
        Return False
    End Method
    

    Method isBackSpace:Int(input_l:Input)
        Return False
    End Method
    

    Method isUp:Int(input_l:Input)
        If Object(input_l) = Object(Self.gameKeyFactory_J2MEKeyFactory_t.UP) Then
            Return True
        End If
        Return False
    End Method
    

    Method isDown:Int(input_l:Input)
        If Object(input_l) = Object(Self.gameKeyFactory_J2MEKeyFactory_t.DOWN) Then
            Return True
        End If
        Return False
    End Method
    

    Method isLeft:Int(input_l:Input)
        If Object(input_l) = Object(Self.gameKeyFactory_J2MEKeyFactory_t.LEFT) Then
            Return True
        End If
        Return False
    End Method
    

    Method isRight:Int(input_l:Input)
        If Object(input_l) = Object(Self.gameKeyFactory_J2MEKeyFactory_t.RIGHT) Then
            Return True
        End If
        Return False
    End Method
    

    Method isEnter:Int(input_l:Input)
        If Object(input_l) = Object(Self.gameKeyFactory_J2MEKeyFactory_t.FIRE) Then
            Return True
        End If
        Return False
    End Method
End Type

Type J2MEKeyFactory_S
    Global jinst:J2MEKeyFactory_S
    Field instance:J2MEKeyFactory

    Function jc:J2MEKeyFactory_S()
        If jinst = Null Then
            jinst = New J2MEKeyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New J2MEKeyFactory.jinit_J2MEKeyFactory()
    End Method
    

    Function getInstance:J2MEKeyFactory()
        Return J2MEKeyFactory_S.jc().instance
    End Function
End Type

