' Generated Code Do Not Modify
' package org.allbinary.logic.io.path
' juses AbPath StringUtil AbPathData PathUtil Exception

Type AbFilePath Extends AbPath
    

    Method jinit_AbFilePath:AbFilePath(aPath:String)
        Self.jinit_AbPath(StringUtil_S.getInstance().EMPTY_STRING, StringUtil_S.getInstance().EMPTY_STRING)
        Local pathData:AbPathData = AbPathData_S.getInstance()
        Local abPathUtil:PathUtil = PathUtil_S.getInstance()
        Self.schema = Self.getSchema(aPath)
        Self.setName(pathData.getNameFromPath(aPath))
        Self.setPath(abPathUtil.adjust(Self.getPathFromPath(abPathUtil.removeNameFromPath(aPath).toString())))
        Return Self
    End Method
End Type

Type AbFilePath_S
    Global jinst:AbFilePath_S

    Function jc:AbFilePath_S()
        If jinst = Null Then
            jinst = New AbFilePath_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

