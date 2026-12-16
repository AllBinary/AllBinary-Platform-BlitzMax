' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Processor GameInputProcessorInterface PlayerGameInputCompositeInterface LogUtil AllBinaryGameCanvas PreGameSelectorPaintable TimeDelayHelper GameState PlayerGameInput ABRunnable SecondaryPlayerQueueFactory SelectSound GameKeyEventHandler CommonStrings Exception GameInputProcessorComposite GameKeyEventUtil Canvas LockedUtil LockedFeatureNotificationUtil ThreadObjectUtil BasicArrayList AllBinaryLayerManager

Type PreGameSelectionGameInputProcessor Extends Processor Implements GameInputProcessorInterface, PlayerGameInputCompositeInterface
    Field logUtil_t:LogUtil
    Field gameCanvas_PreGameSelectionGameInputProcessor:AllBinaryGameCanvas
    Field preGameSelectorPaintable_PreGameSelectionGameInputProcessor_t:PreGameSelectorPaintable
    Field inputTimeHelper_PreGameSelectionGameInputProcessor:TimeDelayHelper
    Field nextGameState_PreGameSelectionGameInputProcessor:GameState
    Field playerGameInput_PreGameSelectionGameInputProcessor_t:PlayerGameInput
    Field lockedIndex_PreGameSelectionGameInputProcessor:Int
    Field abRunnable_PreGameSelectionGameInputProcessor_t:ABRunnable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PreGameSelectionGameInputProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.inputTimeHelper_PreGameSelectionGameInputProcessor = New TimeDelayHelper.jinit_TimeDelayHelper(650)
        Self.abRunnable_PreGameSelectionGameInputProcessor_t = New PreGameSelectionGameInputProcessor_PreGameSelectionRunnable.jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable(Self, Self)
    End Method
    

    Method jinit_PreGameSelectionGameInputProcessor:PreGameSelectionGameInputProcessor(gameCanvas:AllBinaryGameCanvas, preGameSelectorPaintable_l:PreGameSelectorPaintable, nextGameState:GameState, lockedIndex:Int)
        Self.jinit_Processor()
        Self.jfields_PreGameSelectionGameInputProcessor()
        Self.gameCanvas_PreGameSelectionGameInputProcessor = gameCanvas
        Self.preGameSelectorPaintable_PreGameSelectionGameInputProcessor_t = preGameSelectorPaintable_l
        Self.nextGameState_PreGameSelectionGameInputProcessor = nextGameState
        Self.playerGameInput_PreGameSelectionGameInputProcessor_t = New GameInputProcessorComposite.jinit_GameInputProcessorComposite("Pre Game Selection", Self)
        Self.lockedIndex_PreGameSelectionGameInputProcessor = lockedIndex
        Return Self
    End Method
    

    Method process()
        Self.getPlayerGameInput().update()
    End Method
    

    Method onInput(list:BasicArrayList)
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local anyType:Object = list.get(index)
            Local key:Int = GameKeyEventUtil_S.getKey(anyType)
            If (((key = Canvas_S.jc().LEFT) Or (key = Canvas_S.jc().RIGHT)) Or (key = Canvas_S.jc().UP)) Or (key = Canvas_S.jc().DOWN) Then
                If Self.inputTimeHelper_PreGameSelectionGameInputProcessor.isTimeTNT() Then
                    SecondaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
                    Self.getPreGameSelectorPaintable().getPreGameSelectionForm().processInputKey(key)
                    Exit jl1
                End If
            ElseIf key = Canvas_S.jc().KEY_NUM0 Then
                Local selectedIndex:Int = Self.preGameSelectorPaintable_PreGameSelectionGameInputProcessor_t.getPreGameSelectionForm().getSelectedIndex()
                If (selectedIndex < Self.lockedIndex_PreGameSelectionGameInputProcessor) Or (Not LockedUtil_S.getInstance().isLocked()) Then
                    If (Not Self.abRunnable_PreGameSelectionGameInputProcessor_t.isRunning()) Then
                        Self.abRunnable_PreGameSelectionGameInputProcessor_t.setRunning(True)
                        ThreadObjectUtil_S.getInstance().processThread(Self.abRunnable_PreGameSelectionGameInputProcessor_t)
                    End If
                    Exit jl1
                Else
                    LockedFeatureNotificationUtil_S.getInstance().fire()
                End If
            End If
                index :+ 1
            Wend
        End If
        list.clear()
    End Method
    

    Method getPreGameSelectorPaintable:PreGameSelectorPaintable()
        Return Self.preGameSelectorPaintable_PreGameSelectionGameInputProcessor_t
    End Method
    

    Method processInput(layerManager:AllBinaryLayerManager)
    End Method
    

    Method initInputProcessors()
    End Method
    

    Method getName:String()
        Return Self.toString()
    End Method
    

    Method getPlayerGameInput:PlayerGameInput()
        Return Self.playerGameInput_PreGameSelectionGameInputProcessor_t
    End Method
End Type

Type PreGameSelectionGameInputProcessor_S
    Global jinst:PreGameSelectionGameInputProcessor_S

    Function jc:PreGameSelectionGameInputProcessor_S()
        If jinst = Null Then
            jinst = New PreGameSelectionGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type PreGameSelectionGameInputProcessor_PreGameSelectionRunnable Extends ABRunnable
    Field jouter_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable:PreGameSelectionGameInputProcessor
    Field inputProcessor_PreGameSelectionRunnable:PreGameSelectionGameInputProcessor
        

        Method jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable:PreGameSelectionGameInputProcessor_PreGameSelectionRunnable(jouter:PreGameSelectionGameInputProcessor, inputProcessor:PreGameSelectionGameInputProcessor)
            Self.jouter_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable = jouter
            Self.jinit_ABRunnable()
            Self.inputProcessor_PreGameSelectionRunnable = inputProcessor
            Return Self
        End Method
        

        Method run()
            Try
                Self.setRunning(True)
                SecondaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
                Self.inputProcessor_PreGameSelectionRunnable.gameCanvas_PreGameSelectionGameInputProcessor.setGameState(Self.inputProcessor_PreGameSelectionRunnable.nextGameState_PreGameSelectionGameInputProcessor)
                GameKeyEventHandler_S.getInstance().removeListener(Self.inputProcessor_PreGameSelectionRunnable.getPlayerGameInput())
                Self.setRunning(False)
            Catch e:Exception
                Self.setRunning(False)
                Local logUtil_l:LogUtil = LogUtil(LogUtil_S.getInstance())
                Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
                logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
            End Try
        End Method
End Type

Type PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_S
    Global jinst:PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_S

    Function jc:PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_S()
        If jinst = Null Then
            jinst = New PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

