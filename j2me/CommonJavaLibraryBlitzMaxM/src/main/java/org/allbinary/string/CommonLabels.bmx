' Generated Code Do Not Modify
' package org.allbinary.string
' juses

Type CommonLabels Extends JObject
    Field WIDTH_LABEL:String
    Field HEIGHT_LABEL:String
    Field END_LABEL:String
    Field TOTAL_LABEL:String
    Field INDEX_LABEL:String
    Field START_LABEL:String
    Field COMMAND_LABEL:String
    Field NAME_LABEL:String
    Field START:String
    Field ELAPSED:String
    Field CURRENT:String
    Field NEXT_:String
    Field ITEM_LABEL:String
    Field RESULT_:String
    Field COLON_SEP:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommonLabels()
        Self.WIDTH_LABEL = " Width: "
        Self.HEIGHT_LABEL = " Height: "
        Self.END_LABEL = "End: "
        Self.TOTAL_LABEL = "Total: "
        Self.INDEX_LABEL = "index: "
        Self.START_LABEL = "Start: "
        Self.COMMAND_LABEL = "Command: "
        Self.NAME_LABEL = "Name: "
        Self.START = Self.START_LABEL
        Self.ELAPSED = " Elapsed: "
        Self.CURRENT = " Current: "
        Self.NEXT_ = "Next"
        Self.ITEM_LABEL = "Item: "
        Self.RESULT_ = "Result: "
        Self.COLON_SEP = ": "
    End Method

    Method jinit_CommonLabels:CommonLabels()
        Self.jfields_CommonLabels()
        Return Self
    End Method
End Type

Type CommonLabels_S
    Global jinst:CommonLabels_S
    Field instance:CommonLabels

    Function jc:CommonLabels_S()
        If jinst = Null Then
            jinst = New CommonLabels_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CommonLabels.jinit_CommonLabels()
    End Method
    

    Function getInstance:CommonLabels()
        Return CommonLabels_S.jc().instance
    End Function
End Type

