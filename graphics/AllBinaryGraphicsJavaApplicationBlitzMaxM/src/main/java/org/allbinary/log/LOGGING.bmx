' Generated Code Do Not Modify
' package org.allbinary.log
' juses BasicArrayListD BasicArrayList

Type LOGGING Extends JObject
    Field name_LOGGING:String
    

    Method jinit_LOGGING:LOGGING(value:String)
        Self.name_LOGGING = value
        LOGGING_S.jc().logging.add(value)
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name_LOGGING
    End Method
End Type

Type LOGGING_S
    Global jinst:LOGGING_S
    Field logging:BasicArrayList
    Field GRAPHICSPAINT:LOGGING
    Field GRAPHICSCREATION:LOGGING
    Field GRAPHICSDELETION:LOGGING
    Field LOADINGERROR:LOGGING
    Field MENUEVENT:LOGGING
    Field MOUSEEVENT:LOGGING
    Field KEYEVENT:LOGGING
    Field ACTIONEVENT:LOGGING
    Field ADJUSTMENTEVENT:LOGGING
    Field COMPONENTEVENT:LOGGING
    Field CONTAINEREVENT:LOGGING
    Field FOCUSEVENT:LOGGING
    Field HIERARCHYEVENT:LOGGING
    Field INPUTEVENT:LOGGING
    Field INVOCATIONEVENT:LOGGING
    Field ITEMEVENT:LOGGING
    Field PAINTEVENT:LOGGING
    Field TEXTEVENT:LOGGING
    Field WINDOWEVENT:LOGGING

    Function jc:LOGGING_S()
        If jinst = Null Then
            jinst = New LOGGING_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.logging = New BasicArrayListD.jinit_BasicArrayListD()
        Self.GRAPHICSPAINT = New LOGGING.jinit_LOGGING("Graphics Paint")
        Self.GRAPHICSCREATION = New LOGGING.jinit_LOGGING("Graphics Creation")
        Self.GRAPHICSDELETION = New LOGGING.jinit_LOGGING("Graphics Deletion")
        Self.LOADINGERROR = New LOGGING.jinit_LOGGING("Loading Error")
        Self.MENUEVENT = New LOGGING.jinit_LOGGING("Menu Action Event")
        Self.MOUSEEVENT = New LOGGING.jinit_LOGGING("Mouse Action Event")
        Self.KEYEVENT = New LOGGING.jinit_LOGGING("Keyboard Action Event")
        Self.ACTIONEVENT = New LOGGING.jinit_LOGGING("Action Event")
        Self.ADJUSTMENTEVENT = New LOGGING.jinit_LOGGING("Adjustment Action Event")
        Self.COMPONENTEVENT = New LOGGING.jinit_LOGGING("Component Action Event")
        Self.CONTAINEREVENT = New LOGGING.jinit_LOGGING("Container Action Event")
        Self.FOCUSEVENT = New LOGGING.jinit_LOGGING("Focus Action Event")
        Self.HIERARCHYEVENT = New LOGGING.jinit_LOGGING("Hierarchy Action Event")
        Self.INPUTEVENT = New LOGGING.jinit_LOGGING("Input Action Event")
        Self.INVOCATIONEVENT = New LOGGING.jinit_LOGGING("Invocation Action Event")
        Self.ITEMEVENT = New LOGGING.jinit_LOGGING("Item Action Event")
        Self.PAINTEVENT = New LOGGING.jinit_LOGGING("Paint Action Event")
        Self.TEXTEVENT = New LOGGING.jinit_LOGGING("Text Action Event")
        Self.WINDOWEVENT = New LOGGING.jinit_LOGGING("Window Action Event")
    End Method
    

    Function contains:Int(logType:LOGGING)
        Return LOGGING_S.jc().logging.contains(logType.toString())
    End Function
End Type

