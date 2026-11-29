' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses StringUtil CommonStrings CommonSeps SqlStrings AbSqlTable StringMaker Portion

Type AbSqlTableUtil Extends JObject
    Field TABLE_LABEL_AbSqlTableUtil:String
    Field stringUtil_t:StringUtil
    Field commonStrings_t:CommonStrings
    Field commonSeps_t:CommonSeps
    Field sqlStrings_t:SqlStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbSqlTableUtil()
        Self.TABLE_LABEL_AbSqlTableUtil = "Table: "
        Self.stringUtil_t = StringUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.commonSeps_t = CommonSeps_S.getInstance()
        Self.sqlStrings_t = SqlStrings_S.getInstance()
    End Method

    Method jinit_AbSqlTableUtil:AbSqlTableUtil()
        Self.jfields_AbSqlTableUtil()
        Return Self
    End Method
    

    Method backupTable:String(abSqlTable_l:AbSqlTable)
        Local tableName:String = abSqlTable_l.getTableName()
        Return ((Self.TABLE_LABEL_AbSqlTableUtil + tableName) + " Backup Failed")
    End Method
    

    Method restoreTable:String(abSqlTable_l:AbSqlTable, portion_l:Portion)
        Local tableName:String = abSqlTable_l.getTableName()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.TABLE_LABEL_AbSqlTableUtil)
        stringBuffer.append(tableName)
        stringBuffer.append(" Restoration Failed")
        Return stringBuffer.toString()
    End Method
End Type

Type AbSqlTableUtil_S
    Global jinst:AbSqlTableUtil_S
    Field instance:AbSqlTableUtil

    Function jc:AbSqlTableUtil_S()
        If jinst = Null Then
            jinst = New AbSqlTableUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbSqlTableUtil.jinit_AbSqlTableUtil()
    End Method
    

    Function getInstance:AbSqlTableUtil()
        Return AbSqlTableUtil_S.jc().instance
    End Function
End Type

