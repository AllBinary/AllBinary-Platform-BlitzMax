' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses PlayerGameInput AllBinaryGameCanvas SpecialGameInputFactory SpecialGameInputInterface BasicArrayListD GameKeyFactory AllBinaryGameLayerManager BasicArrayList GameKeyEventUtil GameKeyEvent Exception

Type CheatGameInputProcessor Extends PlayerGameInput
    Field PROCESS_GAME_CheatGameInputProcessor:String
    Field gameCanvas_CheatGameInputProcessor:AllBinaryGameCanvas
    Field gameKeyFactory_CheatGameInputProcessor_t:GameKeyFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CheatGameInputProcessor()
        Self.PROCESS_GAME_CheatGameInputProcessor = "processGame"
        Self.gameKeyFactory_CheatGameInputProcessor_t = GameKeyFactory_S.getInstance()
    End Method
    

    Method jinit_CheatGameInputProcessor:CheatGameInputProcessor(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_PlayerGameInput(New BasicArrayListD.jinit_BasicArrayListD(), New BasicArrayListD.jinit_BasicArrayListD(), -1)
        Self.jfields_CheatGameInputProcessor()
        Self.gameCanvas_CheatGameInputProcessor = gameCanvas
        Return Self
    End Method
    

    Method update()
        Try
            Local gameLayerManager:AllBinaryGameLayerManager = Self.gameCanvas_CheatGameInputProcessor.getLayerManager()
            Local list:BasicArrayList = Self.getGameKeyEventList()
            Local size:Int = list.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local anyType:Object = list.objectArray[index]
                Local key:Int = GameKeyEventUtil_S.getKey(anyType)
                If key = Self.gameKeyFactory_CheatGameInputProcessor_t.LEVEL_DOWN.getId() Then
                    CheatGameInputProcessor_S.jc().inputProcessor.strafeLeft()
                    Exit jl1
                ElseIf key = Self.gameKeyFactory_CheatGameInputProcessor_t.LEVEL_UP.getId() Then
                    CheatGameInputProcessor_S.jc().inputProcessor.strafeRight()
                    Exit jl1
                End If
                If key = Self.gameKeyFactory_CheatGameInputProcessor_t.LEFT.getId() Then
                    CheatGameInputProcessor_S.jc().inputProcessor.left()
                    Exit jl1
                ElseIf key = Self.gameKeyFactory_CheatGameInputProcessor_t.RIGHT.getId() Then
                    CheatGameInputProcessor_S.jc().inputProcessor.right()
                    Exit jl1
                ElseIf key = Self.gameKeyFactory_CheatGameInputProcessor_t.UP.getId() Then
                    CheatGameInputProcessor_S.jc().inputProcessor.up()
                    Exit jl1
                ElseIf key = Self.gameKeyFactory_CheatGameInputProcessor_t.DOWN.getId() Then
                    CheatGameInputProcessor_S.jc().inputProcessor.down()
                    Exit jl1
                ElseIf key = Self.gameKeyFactory_CheatGameInputProcessor_t.KEY_NUM1.getId() Then
                    CheatGameInputProcessor_S.jc().inputProcessor.special1(gameLayerManager, GameKeyEvent_S.jc().NONE)
                    Exit jl1
                ElseIf key = Self.gameKeyFactory_CheatGameInputProcessor_t.KEY_NUM3.getId() Then
                    CheatGameInputProcessor_S.jc().inputProcessor.special2(gameLayerManager, GameKeyEvent_S.jc().NONE)
                    Exit jl1
                End If
                    index :+ 1
                Wend
            End If
            list.clear()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.UPDATE, e)
        End Try
    End Method
End Type

Type CheatGameInputProcessor_S
    Global jinst:CheatGameInputProcessor_S
    Field inputProcessor:SpecialGameInputInterface

    Function jc:CheatGameInputProcessor_S()
        If jinst = Null Then
            jinst = New CheatGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.inputProcessor = SpecialGameInputFactory_S.jc().NO_SPECIAL_GAME_INPUT
    End Method
End Type

