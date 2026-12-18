' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses MIDlet CommandListener NullUtil LogUtil CommonStrings StdUtil ABHashtable StringUtil NullCanvas StringMaker Display Displayable ForcedLogUtil EventStrings MIDletStateChangeException PreLogUtil Memory Exception CommonLabels Command

Type AllBinaryMidlet Extends MIDlet Implements CommandListener
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field SET_DISPLAY_AllBinaryMidlet:String
    Field SETTING__AllBinaryMidlet:String
    Field _DISPLAY__AllBinaryMidlet:String
    Field SETTING_NO_TITLE_AllBinaryMidlet:String
    Field hashtable_AllBinaryMidlet_t:ABHashtable
    Field midletDestroyed_AllBinaryMidlet:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryMidlet()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.SET_DISPLAY_AllBinaryMidlet = "setDisplay"
        Self.SETTING__AllBinaryMidlet = "Setting: "
        Self._DISPLAY__AllBinaryMidlet = " Display: "
        Self.SETTING_NO_TITLE_AllBinaryMidlet = "Setting: No Title, Display: "
        Self.hashtable_AllBinaryMidlet_t = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Method jinit_AllBinaryMidlet:AllBinaryMidlet()
        Self.jinit_MIDlet()
        Self.jfields_AllBinaryMidlet()
        Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR_t, Self, "AllBinaryMidlet::AllBinaryMidlet")
        Return Self
    End Method
    

    Method setDisplay(newDisplay:Displayable)
        Local title:String = StringUtil_S.getInstance().EMPTY_STRING
        If Object(newDisplay) <> Object(NullCanvas_S.jc().NULL_CANVAS) Then
            title = newDisplay.getTitle()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.SETTING__AllBinaryMidlet).append(title).append(Self._DISPLAY__AllBinaryMidlet).append(StringUtil_S.getInstance().toString(newDisplay)).toString(), Self, Self.SET_DISPLAY_AllBinaryMidlet)
        End If
        Local display_l:Display = Self.getDisplay()
        display_l.setCurrent(newDisplay)
    End Method
    

    Method getDisplay:Display()
        Return Display_S.getDisplay(Self)
    End Method
    

    Method getCurrentDisplayable:Displayable()
        Return Display_S.getDisplay(Self).getCurrent()
    End Method
    

    Method setDestroyed(destroyed:Int)
        Self.midletDestroyed_AllBinaryMidlet = destroyed
    End Method
    

    Method isDestroyed:Int()
        Return Self.midletDestroyed_AllBinaryMidlet
    End Method
    

    Method startApp()
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method pauseApp()
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method destroyAppInRunnable(unconditional:Int, isProgress:Int)
    End Method
    

    Method destroyApp(unconditional:Int)
        Local METHOD_NAME:String = "AllBinaryMidlet::destroyApp"
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, METHOD_NAME)
            PreLogUtil_S.put(Memory_S.getInfo(), Self, METHOD_NAME)
            Self.setDestroyed(True)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, METHOD_NAME, e)
        End Try
    End Method
    

    Method setStartStateHashtable(hashtable:ABHashtable)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).append(StringUtil_S.getInstance().toString(hashtable)).toString(), Self, "setStartStateHashtable")
        Self.hashtable_AllBinaryMidlet_t = hashtable
    End Method
    

    Method getStartStateHashtable:ABHashtable()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).append(StringUtil_S.getInstance().toString(Self.hashtable_AllBinaryMidlet_t)).toString(), Self, "getStartStateHashtable")
        Return Self.hashtable_AllBinaryMidlet_t
    End Method
    

    Method getCurrentStateHashtable:ABHashtable()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getStateHashtable")
        Return StdUtil_S.getInstance().NULL_TABLE
    End Method
    

    Method commandAction(command_l:Command, displayable_l:Displayable)
    End Method
End Type

Type AllBinaryMidlet_S
    Global jinst:AllBinaryMidlet_S
    Field NULL_ALLBINARY_MIDLET:Object

    Function jc:AllBinaryMidlet_S()
        If jinst = Null Then
            jinst = New AllBinaryMidlet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ALLBINARY_MIDLET = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getNullInstance:AllBinaryMidlet()
        If AllBinaryMidlet_S.jc().NULL_ALLBINARY_MIDLET = NullUtil_S.getInstance().NULL_OBJECT Then
            AllBinaryMidlet_S.jc().NULL_ALLBINARY_MIDLET = New AllBinaryMidlet.jinit_AllBinaryMidlet()
        End If
        Return AllBinaryMidlet(AllBinaryMidlet_S.jc().NULL_ALLBINARY_MIDLET)
    End Function
End Type

