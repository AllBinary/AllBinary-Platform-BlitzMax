' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses CommonSeps

Type SqlStrings Extends JObject
    Field CREATE_DATABASE:String
    Field DROP_TABLE:String
    Field CREATE_TABLE:String
    Field START:String
    Field SELECT_:String
    Field FROM:String
    Field SELECT_ALL:String
    Field WHERE_:String
    Field AND_:String
    Field UPDATE:String
    Field SET:String
    Field SELECT_ALL_FROM:String
    Field DELETE_:String
    Field LIKE_QUOTE:String
    Field INSERT_INTO:String
    Field VALUES:String
    Field ORDER_BY:String
    Field COUNT:String
    Field ASC_:String
    Field DESC:String
    Field PRIMARY_KEY:String
    Field END_:String
    Field EQUAL_QUOTE:String
    Field CLOSE_QUOTE:String
    Field EQUAL_QUOTE_NO_SPACE:String
    Field ESCAPE:String
    Field DOUBLE_ESCAPE:String
    Field MORE_THAN_QUOTE:String
    Field LESS_THAN_QUOTE:String
    Field SINGLE_QUOTE_COMMA_SEP:String
    Field ID:String
    Field SQL_STATEMENT_LABEL:String
    Field COLUMN_VALUE:String
    Field CREATE_RETURN:String
    Field FIELD_VALUE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SqlStrings()
        Self.CREATE_DATABASE = "CREATE DATABASE "
        Self.DROP_TABLE = "DROP TABLE "
        Self.CREATE_TABLE = "CREATE TABLE "
        Self.START = " ("
        Self.SELECT_ = "SELECT "
        Self.FROM = " FROM "
        Self.SELECT_ALL = "SELECT *"
        Self.WHERE_ = " WHERE "
        Self.AND_ = " AND "
        Self.UPDATE = "UPDATE "
        Self.SET = " SET "
        Self.SELECT_ALL_FROM = Self.SELECT_ALL + Self.FROM
        Self.DELETE_ = "DELETE"
        Self.LIKE_QUOTE = " LIKE ~q"
        Self.INSERT_INTO = "INSERT INTO "
        Self.VALUES = " VALUES ('"
        Self.ORDER_BY = "ORDER BY"
        Self.COUNT = "COUNT("
        Self.ASC_ = "ASC"
        Self.DESC = "DESC"
        Self.PRIMARY_KEY = "PRIMARY KEY("
        Self.END_ = ") )"
        Self.EQUAL_QUOTE = " = ~q"
        Self.CLOSE_QUOTE = CommonSeps_S.getInstance().QUOTE
        Self.EQUAL_QUOTE_NO_SPACE = "=~q"
        Self.ESCAPE = "\"
        Self.DOUBLE_ESCAPE = "\\"
        Self.MORE_THAN_QUOTE = " > ~q"
        Self.LESS_THAN_QUOTE = " < ~q"
        Self.SINGLE_QUOTE_COMMA_SEP = "','"
        Self.ID = "ID"
        Self.SQL_STATEMENT_LABEL = "SQL Statement: "
        Self.COLUMN_VALUE = "~nColumn Value: "
        Self.CREATE_RETURN = " Created Successfully"
        Self.FIELD_VALUE = "~nField Value: "
    End Method

    Method jinit_SqlStrings:SqlStrings()
        Self.jfields_SqlStrings()
        Return Self
    End Method
End Type

Type SqlStrings_S
    Global jinst:SqlStrings_S
    Field instance:SqlStrings

    Function jc:SqlStrings_S()
        If jinst = Null Then
            jinst = New SqlStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SqlStrings.jinit_SqlStrings()
    End Method
    

    Function getInstance:SqlStrings()
        Return SqlStrings_S.jc().instance
    End Function
End Type

