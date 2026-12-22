' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses RunnableCanvas PaintableInterface UpdateMyFontInterface BasicColor ProgressPaintable Paintable ABCustomGaugeItem UpdateMyFontProcessor MyFontProcessor AllBinaryMidlet Processor PathFindingThreadPool ThreadPool Exception ProgressEndListener NullCommandListener CanvasStrings StringUtil Font Graphics CommandListener GameCommandsFactory NullCanvas NullPaintable StringMaker SmallIntegerSingletonFactory PreLogUtil

Type ProgressCanvas Extends RunnableCanvas Implements PaintableInterface, UpdateMyFontInterface
    Field hasPainted:Int
    Field backgroundBasicColor_ProgressCanvas:BasicColor
    Field GAUGE_PAINTABLE:Paintable
    Field maxValue_ProgressCanvas:Float
    Field gauge:ABCustomGaugeItem
    Field TEXT_ProgressCanvas_u4:String
    Field updateMyFontProcessor_ProgressCanvas:MyFontProcessor
    Field myFontProcessor_ProgressCanvas_t:MyFontProcessor
    Field allbinaryMidlet_t:AllBinaryMidlet
    Field value_ProgressCanvas:Float
    Field text_ProgressCanvas_u0:String
    Field background_ProgressCanvas:Int
    Field paintable:PaintableInterface
    Field inProgress:Int
    Field IN_GAME_PROCESSOR_ProgressCanvas:Processor
    Field inGameProcessor:Processor
    Field progressEndListener_t:ProgressEndListener
    Field backgroundLabel_ProgressCanvas:String
    Field START_BACKGROUND_ProgressCanvas:String
    Field ADD_PORTION:String
    Field ADD_EARLY_PORTION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ProgressCanvas()
        Self.GAUGE_PAINTABLE = New ProgressPaintable.jinit_ProgressPaintable(Self)
        Self.maxValue_ProgressCanvas = 100.0:Float
        Self.TEXT_ProgressCanvas_u4 = Self.commonStrings_t.LOADING
        Self.updateMyFontProcessor_ProgressCanvas = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_ProgressCanvas_t = Self.updateMyFontProcessor_ProgressCanvas
        Self.allbinaryMidlet_t = AllBinaryMidlet_S.getNullInstance()
        Self.text_ProgressCanvas_u0 = Self.TEXT_ProgressCanvas_u4
        Self.background_ProgressCanvas = True
        Self.paintable = Self.GAUGE_PAINTABLE
        Self.inProgress = False
        Self.IN_GAME_PROCESSOR_ProgressCanvas = New ProgressCanvas_j1.jinit_ProgressCanvas_j1(Self)
        Self.inGameProcessor = Processor_S.getInstance()
        Self.progressEndListener_t = ProgressEndListener_S.jc().instance
        Self.backgroundLabel_ProgressCanvas = "Background AI Game Loading..."
        Self.START_BACKGROUND_ProgressCanvas = "startBackground"
        Self.ADD_PORTION = "addPortion"
        Self.ADD_EARLY_PORTION = "addEarlyPortion"
    End Method
    

    Method jinit_ProgressCanvas:ProgressCanvas(title:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_RunnableCanvas(NullCommandListener_S.jc().NULL_COMMAND_LISTENER, CanvasStrings_S.getInstance().EMPTY_CHILD_NAME_LIST, False)
        Self.jfields_ProgressCanvas()
        Self.backgroundBasicColor_ProgressCanvas = backgroundBasicColor
        Self.gauge = New ABCustomGaugeItem.jinit_ABCustomGaugeItem(StringUtil_S.getInstance().EMPTY_STRING, JR.d2i(Self.maxValue_ProgressCanvas), 0, backgroundBasicColor, foregroundBasicColor)
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.gauge.setHeight(font_l.getHeight() + 2)
        Self.myFontProcessor_ProgressCanvas_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method init(gameMidlet:AllBinaryMidlet)
        Self.allbinaryMidlet_t = gameMidlet
    End Method
    

    Method update(graphics_l:Graphics)
    End Method
    

    Method initCommands(cmdListener:CommandListener)
    End Method
    

    Method getMaxValue:Float()
        Return Self.maxValue_ProgressCanvas
    End Method
    

    Method start()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.START_METHOD_NAME)
        Self.setBackground(True)
        Self.gauge.setHeight(30)
        Self.gauge.setLabel(Self.commonStrings_t.PLEASE_WAIT)
        Self.setText(Self.TEXT_ProgressCanvas_u4)
        Self.setValue(0)
        Self.inGameProcessor = Processor_S.getInstance()
        Self.paintable = Self.GAUGE_PAINTABLE
        Self.inProgress = True
    End Method
    

    Method startBackground(background:Int)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.START_BACKGROUND_ProgressCanvas)
        Self.setBackground(background)
        Self.myFontProcessor_ProgressCanvas_t = Self.updateMyFontProcessor_ProgressCanvas
        Self.gauge.setLabel(Self.backgroundLabel_ProgressCanvas)
        Self.setText(Self.TEXT_ProgressCanvas_u4)
        Self.setValue(0)
        Self.inGameProcessor = Processor_S.getInstance()
        Self.paintable = Self.GAUGE_PAINTABLE
    End Method
    

    Method endActual()
        Self.allbinaryMidlet_t.commandAction(GameCommandsFactory_S.getInstance().SHOW_GAME_CANVAS, NullCanvas_S.jc().NULL_CANVAS)
        Self.inProgress = False
        Self.inGame()
    End Method
    

    Method inGame()
        Self.progressEndListener_t.onEndEvent()
        Self.inGameProcessor = Self.IN_GAME_PROCESSOR_ProgressCanvas
    End Method
    

    Method end_()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.END_METHOD_NAME)
        Self.gauge.setValue(Self.getMaxValue())
        Self.endActual()
        Self.paintable = NullPaintable_S.getInstance()
    End Method
    

    Method endFromInitialLazyLoadingComplete()
        Self.progressEndListener_t.onEndEvent()
        Self.gauge.setValue(Self.getMaxValue())
        Self.inGameProcessor = Self.IN_GAME_PROCESSOR_ProgressCanvas
    End Method
    

    Method isInGame:Int()
        If Self.inGameProcessor = Self.IN_GAME_PROCESSOR_ProgressCanvas Then
            Return True
        End If
        Return False
    End Method
    

    Method endIfPaintedSinceStart()
    End Method
    

    Method addEarlyPortion(value:Int, text:String, index:Int)
        Self.setText(New StringMaker.jinit_StringMaker().append(text).append(SmallIntegerSingletonFactory_S.getInstance().getAt(index).toString()).toString())
        Self.gauge.setValue(Self.gauge.getValue() + (Self.getMaxValue() / Float(value)))
    End Method
    

    Method addPortion(value:Int, text:String, index:Int)
        Self.setText(New StringMaker.jinit_StringMaker().append(text).append(SmallIntegerSingletonFactory_S.getInstance().getAt(index).toString()).toString())
        PreLogUtil_S.put(Self.text_ProgressCanvas_u0, Self, Self.ADD_PORTION)
        Self.gauge.setValue(Self.gauge.getValue() + (Self.getMaxValue() / Float(value)))
    End Method
    

    Method addNormalPortion(value:Int, text:String)
        If Self.text_ProgressCanvas_u0 <> text Then
            PreLogUtil_S.put(text, Self, Self.ADD_PORTION)
        End If
        Self.setText(text)
        Self.gauge.setValue(Self.gauge.getValue() + (Self.getMaxValue() / Float(value)))
    End Method
    

    Method setValue(value:Int)
        Self.value_ProgressCanvas = Float(value)
        Self.gauge.setValue(Float(value))
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.paintable.paint(graphics_l)
    End Method
    

    Method paint2(graphics_l:Graphics)
        Self.myFontProcessor_ProgressCanvas_t.process(graphics_l)
        graphics_l.setColor(Self.backgroundBasicColor_ProgressCanvas.intValue())
        Local jhaN86843:Int = Self.displayInfo.getLastWidth(); graphics_l.fillRect(0, 0, jhaN86843, Self.displayInfo.getLastHeight())
        Self.gauge.paintXY(graphics_l, 0, 0)
        Self.hasPainted = True
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
    

    Method getValue:Float()
        Return Self.value_ProgressCanvas
    End Method
    

    Method setText(text:String)
        Self.text_ProgressCanvas_u0 = text
    End Method
    

    Method getText:String()
        Return Self.text_ProgressCanvas_u0
    End Method
    

    Method setBackground(background:Int)
        Self.background_ProgressCanvas = background
    End Method
    

    Method isBackground:Int()
        Return Self.background_ProgressCanvas
    End Method
End Type

Type ProgressCanvas_S
    Global jinst:ProgressCanvas_S

    Function jc:ProgressCanvas_S()
        If jinst = Null Then
            jinst = New ProgressCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ProgressCanvas_j1 Extends Processor
    Field jouter:ProgressCanvas
    Field pathFindingThreadPool_l:ThreadPool

    Method jinit_ProgressCanvas_j1:ProgressCanvas_j1(jouter:ProgressCanvas)
        Self.jouter = jouter
        Self.jinit_Processor()
        Self.pathFindingThreadPool_l = PathFindingThreadPool_S.getInstance()
        Return Self
    End Method


        Method process()
            Self.pathFindingThreadPool_l.runAPriorityTask()
        End Method
End Type

