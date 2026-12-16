' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Processor GameInputProcessorInterface PlayerGameInputCompositeInterface LogUtil AllBinaryGameCanvas MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface PreGameSelectorPaintable TimeDelayHelper PlayerGameInput ABRunnable SecondaryPlayerQueueFactory SelectSound GameKeyEventHandler CommonStrings Exception GameInputProcessorComposite GameKeyEventUtil Canvas LockedUtil LockedFeatureNotificationUtil ThreadObjectUtil BasicArrayList AllBinaryLayerManager

Type MapSelectionGameInputProcessor Extends Processor Implements GameInputProcessorInterface, PlayerGameInputCompositeInterface
    Field logUtil_t:LogUtil
    Field gameCanvas_MapSelectionGameInputProcessor:AllBinaryGameCanvas
    Field raceTrackGeographicMapInterfaceFactoryInterface_MapSelectionGameInputProcessor:MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface
    Field preGameSelectorPaintable_MapSelectionGameInputProcessor_t:PreGameSelectorPaintable
    Field inputTimeHelper_MapSelectionGameInputProcessor:TimeDelayHelper
    Field playerGameInput_MapSelectionGameInputProcessor_t:PlayerGameInput
    Field lockedIndex_MapSelectionGameInputProcessor:Int
    Field abRunnable_MapSelectionGameInputProcessor_t:ABRunnable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MapSelectionGameInputProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.inputTimeHelper_MapSelectionGameInputProcessor = New TimeDelayHelper.jinit_TimeDelayHelper(650)
        Self.abRunnable_MapSelectionGameInputProcessor_t = New MapSelectionGameInputProcessor_MapSelectionRunnable.jinit_MapSelectionGameInputProcessor_MapSelectionRunnable(Self, Self)
    End Method
    

    Method jinit_MapSelectionGameInputProcessor:MapSelectionGameInputProcessor(gameCanvas:AllBinaryGameCanvas, raceTrackGeographicMapInterfaceFactoryInterface:MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable:PreGameSelectorPaintable, lockedIndex:Int)
        Self.jinit_Processor()
        Self.jfields_MapSelectionGameInputProcessor()
        Self.gameCanvas_MapSelectionGameInputProcessor = gameCanvas
        Self.raceTrackGeographicMapInterfaceFactoryInterface_MapSelectionGameInputProcessor = raceTrackGeographicMapInterfaceFactoryInterface
        Self.preGameSelectorPaintable_MapSelectionGameInputProcessor_t = mapSelectorPaintable
        Self.playerGameInput_MapSelectionGameInputProcessor_t = New GameInputProcessorComposite.jinit_GameInputProcessorComposite("Map Selection", Self)
        Self.lockedIndex_MapSelectionGameInputProcessor = lockedIndex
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
                If Self.inputTimeHelper_MapSelectionGameInputProcessor.isTimeTNT() Then
                    SecondaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
                    Self.preGameSelectorPaintable_MapSelectionGameInputProcessor_t.getPreGameSelectionForm().processInputKey(key)
                    Exit jl1
                End If
            ElseIf key = Canvas_S.jc().KEY_NUM0 Then
                Local selectedIndex:Int = Self.preGameSelectorPaintable_MapSelectionGameInputProcessor_t.getPreGameSelectionForm().getSelectedIndex()
                If (selectedIndex < Self.lockedIndex_MapSelectionGameInputProcessor) Or (Not LockedUtil_S.getInstance().isLocked()) Then
                    If (Not Self.abRunnable_MapSelectionGameInputProcessor_t.isRunning()) Then
                        Self.abRunnable_MapSelectionGameInputProcessor_t.setRunning(True)
                        ThreadObjectUtil_S.getInstance().processThread(Self.abRunnable_MapSelectionGameInputProcessor_t)
                    End If
                    Exit jl1
                Else
                    LockedFeatureNotificationUtil_S.getInstance().fire()
                End If
            End If
            list.clear()
                index :+ 1
            Wend
        End If
    End Method
    

    Method processInput(layerManager:AllBinaryLayerManager)
    End Method
    

    Method initInputProcessors()
    End Method
    

    Method getName:String()
        Return Self.toString()
    End Method
    

    Method getPlayerGameInput:PlayerGameInput()
        Return Self.playerGameInput_MapSelectionGameInputProcessor_t
    End Method
End Type

Type MapSelectionGameInputProcessor_S
    Global jinst:MapSelectionGameInputProcessor_S

    Function jc:MapSelectionGameInputProcessor_S()
        If jinst = Null Then
            jinst = New MapSelectionGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type MapSelectionGameInputProcessor_MapSelectionRunnable Extends ABRunnable
    Field jouter_MapSelectionGameInputProcessor_MapSelectionRunnable:MapSelectionGameInputProcessor
    Field inputProcessor_MapSelectionRunnable:MapSelectionGameInputProcessor
        

        Method jinit_MapSelectionGameInputProcessor_MapSelectionRunnable:MapSelectionGameInputProcessor_MapSelectionRunnable(jouter:MapSelectionGameInputProcessor, inputProcessor:MapSelectionGameInputProcessor)
            Self.jouter_MapSelectionGameInputProcessor_MapSelectionRunnable = jouter
            Self.jinit_ABRunnable()
            Self.inputProcessor_MapSelectionRunnable = inputProcessor
            Return Self
        End Method
        

        Method run()
            Try
                Self.setRunning(True)
                SecondaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
                Local track:Int = Self.inputProcessor_MapSelectionRunnable.preGameSelectorPaintable_MapSelectionGameInputProcessor_t.getPreGameSelectionForm().getSelectedIndex() + 1
                Local wave:Int = Self.inputProcessor_MapSelectionRunnable.raceTrackGeographicMapInterfaceFactoryInterface_MapSelectionGameInputProcessor.getFirstWaveWithTrack(track)
                Self.inputProcessor_MapSelectionRunnable.gameCanvas_MapSelectionGameInputProcessor.getLayerManager().getGameInfo().setCurrentLevel(wave)
                Self.inputProcessor_MapSelectionRunnable.gameCanvas_MapSelectionGameInputProcessor.buildGameInit(False)
                GameKeyEventHandler_S.getInstance().removeListener(Self.inputProcessor_MapSelectionRunnable.getPlayerGameInput())
                Self.setRunning(False)
            Catch e:Exception
                Self.setRunning(False)
                Local logUtil_l:LogUtil = LogUtil(LogUtil_S.getInstance())
                Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
                logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
            End Try
        End Method
End Type

Type MapSelectionGameInputProcessor_MapSelectionRunnable_S
    Global jinst:MapSelectionGameInputProcessor_MapSelectionRunnable_S

    Function jc:MapSelectionGameInputProcessor_MapSelectionRunnable_S()
        If jinst = Null Then
            jinst = New MapSelectionGameInputProcessor_MapSelectionRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

