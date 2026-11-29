' Generated Code Do Not Modify
' package org.allbinary.osgi
' juses VisitorInterface JBoolean OSGIServiceInterface

Interface OSGIServiceVisitorInterface Extends VisitorInterface
    Method visit:JBoolean(osgiServiceInterface_l:OSGIServiceInterface)
End Interface

Type OSGIServiceVisitorInterface_S
    Global jinst:OSGIServiceVisitorInterface_S

    Function jc:OSGIServiceVisitorInterface_S()
        If jinst = Null Then
            jinst = New OSGIServiceVisitorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

