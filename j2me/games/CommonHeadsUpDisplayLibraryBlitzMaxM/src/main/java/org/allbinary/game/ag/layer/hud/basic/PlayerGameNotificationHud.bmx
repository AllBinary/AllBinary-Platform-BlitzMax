' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic
' juses GameNotificationHud UpdateMyFontInterface GameTickTimeDelayHelperFactory GameTickTimeDelayHelper StringUtil DisplayInfoSingleton TimeDelayHelper CircularIndexUtil GameNotification SetAndRemoveProcessor Processor NextUnremoveableProcessor CustomGPoint GameNotificationEventHandler BasicColor Font LogUtil CommonStrings Exception Graphics GPoint StringMaker JInteger JBoolean GameAdStateFactory GameAdState

Type PlayerGameNotificationHud Extends GameNotificationHud Implements UpdateMyFontInterface
    Field gameTickTimeDelayHelper_PlayerGameNotificationHud_t:GameTickTimeDelayHelper
    Field EMPTY_STRING_PlayerGameNotificationHud:String
    Field displayInfo_PlayerGameNotificationHud:DisplayInfoSingleton
    Field timeDelayHelper_PlayerGameNotificationHud_t:TimeDelayHelper
    Field circularIndexUtil_PlayerGameNotificationHud_t:CircularIndexUtil
    Field gameNotification_PlayerGameNotificationHud_t:GameNotification
    Field permanentGameNotification_PlayerGameNotificationHud:GameNotification
    Field setAndRemoveProcessor_PlayerGameNotificationHud:Processor
    Field nextUnremoveableProcessor_PlayerGameNotificationHud:Processor
    Field processor_PlayerGameNotificationHud_t:Processor
    Field PERMANENT_GAME_NOTIFICATION_PlayerGameNotificationHud:String
    Field lastString_PlayerGameNotificationHud:String
    Field string__PlayerGameNotificationHud_t:String
    Field point_PlayerGameNotificationHud:CustomGPoint
    Field width_PlayerGameNotificationHud:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlayerGameNotificationHud()
        Self.gameTickTimeDelayHelper_PlayerGameNotificationHud_t = GameTickTimeDelayHelperFactory_S.getInstance()
        Self.EMPTY_STRING_PlayerGameNotificationHud = StringUtil_S.getInstance().EMPTY_STRING
        Self.displayInfo_PlayerGameNotificationHud = DisplayInfoSingleton_S.getInstance()
        Self.timeDelayHelper_PlayerGameNotificationHud_t = New TimeDelayHelper.jinit_TimeDelayHelper(0)
        Self.gameNotification_PlayerGameNotificationHud_t = New GameNotification.jinit_GameNotification()
        Self.permanentGameNotification_PlayerGameNotificationHud = New GameNotification.jinit_GameNotification()
        Self.setAndRemoveProcessor_PlayerGameNotificationHud = New SetAndRemoveProcessor.jinit_SetAndRemoveProcessor(Self)
        Self.nextUnremoveableProcessor_PlayerGameNotificationHud = New NextUnremoveableProcessor.jinit_NextUnremoveableProcessor(Self)
        Self.processor_PlayerGameNotificationHud_t = Processor_S.getInstance()
        Self.PERMANENT_GAME_NOTIFICATION_PlayerGameNotificationHud = "Permanent Game Notification: "
        Self.lastString_PlayerGameNotificationHud = StringUtil_S.getInstance().EMPTY_STRING
        Self.string__PlayerGameNotificationHud_t = Self.EMPTY_STRING_PlayerGameNotificationHud
        Self.point_PlayerGameNotificationHud = CustomGPoint_S.jc().NULL_CUSTOM_POINT
    End Method
    

    Method jinit_PlayerGameNotificationHud:PlayerGameNotificationHud(location:Int, direction:Int, bufferZone:Int, basicColor_l:BasicColor)
        Self.jinit_GameNotificationHud(location, direction, bufferZone, basicColor_l)
        Self.jfields_PlayerGameNotificationHud()
        Self.circularIndexUtil_PlayerGameNotificationHud_t = CircularIndexUtil_S.createInstance(0)
        Local gameNotificationEventHandler_l:GameNotificationEventHandler = GameNotificationEventHandler_S.getInstance()
        gameNotificationEventHandler_l.removeAllListeners()
        gameNotificationEventHandler_l.addListenerInterface(Self)
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Try
            Super.updateMeasurement(graphics_l)
            Local font_l:Font = graphics_l.getFont()
            Self.width_PlayerGameNotificationHud = font_l.stringWidth(Self.string__PlayerGameNotificationHud_t)
            Self.processor_PlayerGameNotificationHud_t.process()
            Self.processor_PlayerGameNotificationHud_t = Processor_S.getInstance()
        Catch e:Exception
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.UPDATE, e)
        End Try
    End Method
    

    Method getPoint:GPoint(x:Int, y:Int)
        Self.point_PlayerGameNotificationHud = CustomGPoint_S.getInstance3(0, 0)
        Self.point_PlayerGameNotificationHud.setX(x)
        Self.point_PlayerGameNotificationHud.setY(y)
        Return Self.point_PlayerGameNotificationHud
    End Method
    

    Method add(string__l:String, seconds:JInteger, basicColor_l:BasicColor, permanent:JBoolean)
        If permanent.booleanValue() Then
            If Self.lastString_PlayerGameNotificationHud <> string__l Then
                Self.lastString_PlayerGameNotificationHud = string__l
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.PERMANENT_GAME_NOTIFICATION_PlayerGameNotificationHud).append(string__l).toString(), Self, Self.commonStrings_t.ADD)
            End If
            Self.permanentGameNotification_PlayerGameNotificationHud.add(string__l, seconds, basicColor_l)
            Self.circularIndexUtil_PlayerGameNotificationHud_t.setSize(Self.permanentGameNotification_PlayerGameNotificationHud.getSize())
        Else
            Self.gameNotification_PlayerGameNotificationHud_t.add(string__l, seconds, basicColor_l)
        End If
    End Method
    

    Method processTick()
        If Self.timeDelayHelper_PlayerGameNotificationHud_t.isTime(Self.gameTickTimeDelayHelper_PlayerGameNotificationHud_t.startTime) Then
            Local gameAdState_l:GameAdState = GameAdStateFactory_S.getInstance().getCurrentInstance()
            If gameAdState_l.isShowingAtLocation(Self.getLocation()) Then
                Self.offsetY = -54
            Else
                Self.offsetY = 0
            End If
            If Self.gameNotification_PlayerGameNotificationHud_t.getSize() > 0 Then
                Self.setAndRemove()
            ElseIf Self.permanentGameNotification_PlayerGameNotificationHud.getSize() > 0 Then
                Self.setNextUnremoveable()
            Else
                Self.string__PlayerGameNotificationHud_t = Self.EMPTY_STRING_PlayerGameNotificationHud
            End If
        End If
    End Method
    

    Method setAndRemove()
        Self.string__PlayerGameNotificationHud_t = jcast_PlayerGameNotificationHud_string(Self.gameNotification_PlayerGameNotificationHud_t.stringList.removeAt(0))
        Self.processor_PlayerGameNotificationHud_t = Self.setAndRemoveProcessor_PlayerGameNotificationHud
    End Method
    

    Method setAndRemoveProcess()
        Self.setX((Self.displayInfo_PlayerGameNotificationHud.getLastWidth() - Self.width_PlayerGameNotificationHud) Sar 1)
        Self.point_PlayerGameNotificationHud.setX(Self.getX())
        Self.point_PlayerGameNotificationHud.setY(Self.getY())
        Local time:JInteger = JInteger(Self.gameNotification_PlayerGameNotificationHud_t.timeList.removeAt(0))
        Local iTime:Int = time.intValue() * 1000
        If iTime = 0 Then
            iTime = 500
        End If
        Self.timeDelayHelper_PlayerGameNotificationHud_t.delay = iTime
        Self.setBasicColorP(jcast_PlayerGameNotificationHud_basiccolor(Self.gameNotification_PlayerGameNotificationHud_t.colorList.removeAt(0)))
    End Method
    

    Method setNextUnremoveable()
        Local index:Int = Self.circularIndexUtil_PlayerGameNotificationHud_t.getIndex()
        Self.string__PlayerGameNotificationHud_t = jcast_PlayerGameNotificationHud_string(Self.permanentGameNotification_PlayerGameNotificationHud.stringList.objectArray[index])
        Self.processor_PlayerGameNotificationHud_t = Self.nextUnremoveableProcessor_PlayerGameNotificationHud
    End Method
    

    Method setNextUnremoveableProcess()
        Local index:Int = Self.circularIndexUtil_PlayerGameNotificationHud_t.getIndex()
        Self.setX((Self.displayInfo_PlayerGameNotificationHud.getLastWidth() - Self.width_PlayerGameNotificationHud) Sar 1)
        Self.point_PlayerGameNotificationHud.setX(Self.getX())
        Self.point_PlayerGameNotificationHud.setY(Self.getY())
        Local time:JInteger = JInteger(Self.permanentGameNotification_PlayerGameNotificationHud.timeList.objectArray[index])
        Self.timeDelayHelper_PlayerGameNotificationHud_t.delay = time.intValue() * 1000
        Self.setBasicColorP(jcast_PlayerGameNotificationHud_basiccolor(Self.permanentGameNotification_PlayerGameNotificationHud.colorList.objectArray[index]))
        Self.circularIndexUtil_PlayerGameNotificationHud_t.next_()
    End Method
    

    Method clear()
        Self.gameNotification_PlayerGameNotificationHud_t.clear()
        Self.permanentGameNotification_PlayerGameNotificationHud.clear()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_t.process(graphics_l)
        Super.paintString(graphics_l, Self.string__PlayerGameNotificationHud_t)
    End Method
End Type

Type PlayerGameNotificationHud_S
    Global jinst:PlayerGameNotificationHud_S

    Function jc:PlayerGameNotificationHud_S()
        If jinst = Null Then
            jinst = New PlayerGameNotificationHud_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_PlayerGameNotificationHud_string:String(o:Object)
    Return String(o)
End Function

Function jcast_PlayerGameNotificationHud_basiccolor:BasicColor(o:Object)
    Return BasicColor(o)
End Function

