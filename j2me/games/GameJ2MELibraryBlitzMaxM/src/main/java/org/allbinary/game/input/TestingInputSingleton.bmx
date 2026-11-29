' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses AllBinaryGameLayer GameInputInterface GameInputProcessor InputFactory StringUtil RectangleFactory ViewPosition GameInputProcessorUtil NullPaintable PaintableInterface TestInputInterface Canvas AllBinaryLayerManager GameKeyEvent Exception BasicArrayList Graphics

Type TestingInputSingleton Extends AllBinaryGameLayer Implements GameInputInterface
    Field inputProcessorArray:GameInputProcessor[]
    Field testInputPaintable_TestingInputSingleton:PaintableInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TestingInputSingleton()
        Self.inputProcessorArray = New GameInputProcessor[InputFactory_S.getInstance().MAX]
        Self.testInputPaintable_TestingInputSingleton = NullPaintable_S.getInstance()
    End Method
    

    Method jinit_TestingInputSingleton:TestingInputSingleton()
        Self.jinit_AllBinaryGameLayer(StringUtil_S.getInstance().EMPTY_STRING, RectangleFactory_S.jc().SINGLETON, ViewPosition_S.getInstanceD())
        Self.jfields_TestingInputSingleton()
        GameInputProcessorUtil_S.init(Self.inputProcessorArray)
        Return Self
    End Method
    

    Method initInputProcessors()
    End Method
    

    Method initInputProcessorsForTestInput(aTestInputInterface:TestInputInterface)
        Local testInputInterface_l:TestInputInterface = aTestInputInterface
        Self.testInputPaintable_TestingInputSingleton = testInputInterface_l
        Self.inputProcessorArray[Canvas_S.jc().UP] = New TestingInputSingleton_j1.jinit_TestingInputSingleton_j1(Self, testInputInterface_l)
        Self.inputProcessorArray[Canvas_S.jc().DOWN] = New TestingInputSingleton_j2.jinit_TestingInputSingleton_j2(Self, testInputInterface_l)
        Self.inputProcessorArray[Canvas_S.jc().LEFT] = New TestingInputSingleton_j3.jinit_TestingInputSingleton_j3(Self, testInputInterface_l)
        Self.inputProcessorArray[Canvas_S.jc().RIGHT] = New TestingInputSingleton_j4.jinit_TestingInputSingleton_j4(Self, testInputInterface_l)
        Self.inputProcessorArray[Canvas_S.jc().KEY_NUM7] = New TestingInputSingleton_j5.jinit_TestingInputSingleton_j5(Self, testInputInterface_l)
        Self.inputProcessorArray[Canvas_S.jc().KEY_NUM9] = New TestingInputSingleton_j6.jinit_TestingInputSingleton_j6(Self, testInputInterface_l)
        GameInputProcessorUtil_S.init(Self.inputProcessorArray)
    End Method
    

    Method processInputList(allbinaryLayerManager_l:AllBinaryLayerManager, list:BasicArrayList)
        Local key:Int = 0
        Local gameKeyEvent_l:GameKeyEvent
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            gameKeyEvent_l = (GameKeyEvent(list.objectArray[index]))
            key = gameKeyEvent_l.getKey()
            Self.inputProcessorArray[key].processEvent(allbinaryLayerManager_l, GameKeyEvent_S.jc().NONE)
                index :+ 1
            Wend
        End If
    End Method
    

    Method processInput(allbinaryLayerManager_l:AllBinaryLayerManager)
        Self.processInputList(allbinaryLayerManager_l, Self.getGameKeyEventList())
        Self.getGameKeyEventList().clear()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.testInputPaintable_TestingInputSingleton.paint(graphics_l)
    End Method
    

    Method implmentsGameInputInterface:Int()
        Return True
    End Method
End Type

Type TestingInputSingleton_S
    Global jinst:TestingInputSingleton_S
    Field instance:TestingInputSingleton

    Function jc:TestingInputSingleton_S()
        If jinst = Null Then
            jinst = New TestingInputSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TestingInputSingleton.jinit_TestingInputSingleton()
    End Method
    

    Function getInstance:TestingInputSingleton()
        Return TestingInputSingleton_S.jc().instance
    End Function
End Type

Type TestingInputSingleton_j1 Extends GameInputProcessor
    Field jouter:TestingInputSingleton
    Field testInputInterface_l:TestInputInterface

    Method jinit_TestingInputSingleton_j1:TestingInputSingleton_j1(jouter:TestingInputSingleton, testInputInterface_l:TestInputInterface)
        Self.jouter = jouter
        Self.testInputInterface_l = testInputInterface_l
        Self.jinit_GameInputProcessor()
        Return Self
    End Method


            Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
                Self.testInputInterface_l.up()
            End Method
End Type

Type TestingInputSingleton_j2 Extends GameInputProcessor
    Field jouter:TestingInputSingleton
    Field testInputInterface_l:TestInputInterface

    Method jinit_TestingInputSingleton_j2:TestingInputSingleton_j2(jouter:TestingInputSingleton, testInputInterface_l:TestInputInterface)
        Self.jouter = jouter
        Self.testInputInterface_l = testInputInterface_l
        Self.jinit_GameInputProcessor()
        Return Self
    End Method


            Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
                Self.testInputInterface_l.down()
            End Method
End Type

Type TestingInputSingleton_j3 Extends GameInputProcessor
    Field jouter:TestingInputSingleton
    Field testInputInterface_l:TestInputInterface

    Method jinit_TestingInputSingleton_j3:TestingInputSingleton_j3(jouter:TestingInputSingleton, testInputInterface_l:TestInputInterface)
        Self.jouter = jouter
        Self.testInputInterface_l = testInputInterface_l
        Self.jinit_GameInputProcessor()
        Return Self
    End Method


            Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
                Self.testInputInterface_l.left()
            End Method
End Type

Type TestingInputSingleton_j4 Extends GameInputProcessor
    Field jouter:TestingInputSingleton
    Field testInputInterface_l:TestInputInterface

    Method jinit_TestingInputSingleton_j4:TestingInputSingleton_j4(jouter:TestingInputSingleton, testInputInterface_l:TestInputInterface)
        Self.jouter = jouter
        Self.testInputInterface_l = testInputInterface_l
        Self.jinit_GameInputProcessor()
        Return Self
    End Method


            Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
                Self.testInputInterface_l.right()
            End Method
End Type

Type TestingInputSingleton_j5 Extends GameInputProcessor
    Field jouter:TestingInputSingleton
    Field testInputInterface_l:TestInputInterface

    Method jinit_TestingInputSingleton_j5:TestingInputSingleton_j5(jouter:TestingInputSingleton, testInputInterface_l:TestInputInterface)
        Self.jouter = jouter
        Self.testInputInterface_l = testInputInterface_l
        Self.jinit_GameInputProcessor()
        Return Self
    End Method


            Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
                Self.testInputInterface_l.strafeLeft()
            End Method
End Type

Type TestingInputSingleton_j6 Extends GameInputProcessor
    Field jouter:TestingInputSingleton
    Field testInputInterface_l:TestInputInterface

    Method jinit_TestingInputSingleton_j6:TestingInputSingleton_j6(jouter:TestingInputSingleton, testInputInterface_l:TestInputInterface)
        Self.jouter = jouter
        Self.testInputInterface_l = testInputInterface_l
        Self.jinit_GameInputProcessor()
        Return Self
    End Method


            Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
                Self.testInputInterface_l.strafeRight()
            End Method
End Type

