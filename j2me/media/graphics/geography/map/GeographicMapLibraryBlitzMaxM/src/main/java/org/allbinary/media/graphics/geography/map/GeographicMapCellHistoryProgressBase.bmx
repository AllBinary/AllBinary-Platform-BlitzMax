' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses RuntimeException

Type GeographicMapCellHistoryProgressBase Extends JObject
    

    Method jinit_GeographicMapCellHistoryProgressBase:GeographicMapCellHistoryProgressBase()
        Return Self
    End Method
    

    Method init()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isAnyProgress:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type GeographicMapCellHistoryProgressBase_S
    Global jinst:GeographicMapCellHistoryProgressBase_S
    Field instance:GeographicMapCellHistoryProgressBase

    Function jc:GeographicMapCellHistoryProgressBase_S()
        If jinst = Null Then
            jinst = New GeographicMapCellHistoryProgressBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GeographicMapCellHistoryProgressBase.jinit_GeographicMapCellHistoryProgressBase()
    End Method
    

    Function getInstance:GeographicMapCellHistoryProgressBase()
        Return GeographicMapCellHistoryProgressBase_S.jc().instance
    End Function
End Type

