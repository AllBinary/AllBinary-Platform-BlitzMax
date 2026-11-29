' Generated Code Do Not Modify
' package org.allbinary.opengles
' juses GL11 GL2 GL Buffer FloatBuffer IntBuffer

Type JOGL11 Extends JOGL10 Implements GL11
    Field gl11_JOGL11:GL2
    

    Method jinit_JOGL11:JOGL11(gl_l:GL)
        Self.jinit_JOGL11(gl_l, GL2(gl_l))
        Return Self
    End Method
    

    Method jinit_JOGL11:JOGL11(gl_l:GL, gl2_l:GL2)
        Self.jinit_JOGL10(gl_l, gl2_l)
        Self.gl11_JOGL11 = Self.getJOGLGL()
        Return Self
    End Method
    

    Method glBindBuffer(target:Int, buffer_l:Int)
        Self.gl11_JOGL11.glBindBuffer(target, buffer_l)
    End Method
    

    Method glBufferData(target:Int, size:Int, data:Buffer, usage:Int)
        Self.gl11_JOGL11.glBufferData(target, size, data, usage)
    End Method
    

    Method glBufferSubData(target:Int, offset:Int, size:Int, data:Buffer)
        Self.gl11_JOGL11.glBufferSubData(target, offset, size, data)
    End Method
    

    Method glClipPlanef(plane:Int, equation:Float[], offset:Int)
        Self.gl11_JOGL11.glClipPlanef(plane, equation, offset)
    End Method
    

    Method glClipPlanef(plane:Int, equation:FloatBuffer)
        Self.gl11_JOGL11.glClipPlanef(plane, equation)
    End Method
    

    Method glColor4ub(red:Int, green:Int, blue:Int, alpha:Int)
        Self.gl11_JOGL11.glColor4ub(red, green, blue, alpha)
    End Method
    

    Method glColorPointer(size:Int, type_:Int, stride:Int, offset:Int)
        Self.gl11_JOGL11.glColorPointer(size, type_, stride, offset)
    End Method
    

    Method glDeleteBuffers(n:Int, buffers:Int[], offset:Int)
        Self.gl11_JOGL11.glDeleteBuffers(n, buffers, offset)
    End Method
    

    Method glDeleteBuffers(n:Int, buffers:IntBuffer)
        Self.gl11_JOGL11.glDeleteBuffers(n, buffers)
    End Method
    

    Method glDrawElements(mode:Int, count:Int, type_:Int, offset:Int)
        Self.gl11_JOGL11.glDrawElements(mode, count, type_, offset)
    End Method
    

    Method glGenBuffers(n:Int, buffers:Int[], offset:Int)
        Self.gl11_JOGL11.glGenBuffers(n, buffers, offset)
    End Method
    

    Method glGenBuffers(n:Int, buffers:IntBuffer)
        Self.gl11_JOGL11.glGenBuffers(n, buffers)
    End Method
    

    Method glGetBufferParameteriv(target:Int, pname:Int, params:Int[], offset:Int)
        Self.gl11_JOGL11.glGetBufferParameteriv(target, pname, params, offset)
    End Method
    

    Method glGetBufferParameteriv(target:Int, pname:Int, params:IntBuffer)
        Self.gl11_JOGL11.glGetBufferParameteriv(target, pname, params)
    End Method
    

    Method glGetClipPlanef(pname:Int, eqn:Float[], offset:Int)
        Self.gl11_JOGL11.glGetClipPlanef(pname, eqn, offset)
    End Method
    

    Method glGetClipPlanef(pname:Int, eqn:FloatBuffer)
        Self.gl11_JOGL11.glGetClipPlanef(pname, eqn)
    End Method
    

    Method glGetFloatv(pname:Int, params:Float[], offset:Int)
        Self.gl11_JOGL11.glGetFloatv(pname, params, offset)
    End Method
    

    Method glGetFloatv(pname:Int, params:FloatBuffer)
        Self.gl11_JOGL11.glGetFloatv(pname, params)
    End Method
    

    Method glGetLightfv(light:Int, pname:Int, params:Float[], offset:Int)
        Self.gl11_JOGL11.glGetLightfv(light, pname, params, offset)
    End Method
    

    Method glGetLightfv(light:Int, pname:Int, params:FloatBuffer)
        Self.gl11_JOGL11.glGetLightfv(light, pname, params)
    End Method
    

    Method glGetMaterialfv(face:Int, pname:Int, params:Float[], offset:Int)
        Self.gl11_JOGL11.glGetMaterialfv(face, pname, params, offset)
    End Method
    

    Method glGetMaterialfv(face:Int, pname:Int, params:FloatBuffer)
        Self.gl11_JOGL11.glGetMaterialfv(face, pname, params)
    End Method
    

    Method glGetTexEnviv(env:Int, pname:Int, params:Int[], offset:Int)
        Self.gl11_JOGL11.glGetTexEnviv(env, pname, params, offset)
    End Method
    

    Method glGetTexEnviv(env:Int, pname:Int, params:IntBuffer)
        Self.gl11_JOGL11.glGetTexEnviv(env, pname, params)
    End Method
    

    Method glGetTexParameterfv(target:Int, pname:Int, params:Float[], offset:Int)
        Self.gl11_JOGL11.glGetTexParameterfv(target, pname, params, offset)
    End Method
    

    Method glGetTexParameterfv(target:Int, pname:Int, params:FloatBuffer)
        Self.gl11_JOGL11.glGetTexParameterfv(target, pname, params)
    End Method
    

    Method glGetTexParameteriv(target:Int, pname:Int, params:Int[], offset:Int)
        Self.gl11_JOGL11.glGetTexParameteriv(target, pname, params, offset)
    End Method
    

    Method glGetTexParameteriv(target:Int, pname:Int, params:IntBuffer)
        Self.gl11_JOGL11.glGetTexParameteriv(target, pname, params)
    End Method
    

    Method glIsBuffer:Int(buffer_l:Int)
        Return Self.gl11_JOGL11.glIsBuffer(buffer_l)
    End Method
    

    Method glIsEnabled:Int(cap:Int)
        Return Self.gl11_JOGL11.glIsEnabled(cap)
    End Method
    

    Method glIsTexture:Int(texture:Int)
        Return Self.gl11_JOGL11.glIsTexture(texture)
    End Method
    

    Method glNormalPointer(type_:Int, stride:Int, offset:Int)
        Self.gl11_JOGL11.glNormalPointer(type_, stride, offset)
    End Method
    

    Method glPointParameterf(pname:Int, param:Float)
        Self.gl11_JOGL11.glPointParameterf(pname, param)
    End Method
    

    Method glPointParameterfv(pname:Int, params:Float[], offset:Int)
        Self.gl11_JOGL11.glPointParameterfv(pname, params, offset)
    End Method
    

    Method glPointParameterfv(pname:Int, params:FloatBuffer)
        Self.gl11_JOGL11.glPointParameterfv(pname, params)
    End Method
    

    Method glTexCoordPointer(size:Int, type_:Int, stride:Int, offset:Int)
        Self.gl11_JOGL11.glTexCoordPointer(size, type_, stride, offset)
    End Method
    

    Method glTexEnvi(target:Int, pname:Int, param:Int)
        Self.gl11_JOGL11.glTexEnvi(target, pname, param)
    End Method
    

    Method glTexEnviv(target:Int, pname:Int, params:Int[], offset:Int)
        Self.gl11_JOGL11.glTexEnviv(target, pname, params, offset)
    End Method
    

    Method glTexEnviv(target:Int, pname:Int, params:IntBuffer)
        Self.gl11_JOGL11.glTexEnviv(target, pname, params)
    End Method
    

    Method glTexParameterfv(target:Int, pname:Int, params:Float[], offset:Int)
        Self.gl11_JOGL11.glTexParameterfv(target, pname, params, offset)
    End Method
    

    Method glTexParameterfv(target:Int, pname:Int, params:FloatBuffer)
        Self.gl11_JOGL11.glTexParameterfv(target, pname, params)
    End Method
    

    Method glTexParameteri(target:Int, pname:Int, param:Int)
        Self.gl11_JOGL11.glTexParameteri(target, pname, param)
    End Method
    

    Method glTexParameteriv(target:Int, pname:Int, params:Int[], offset:Int)
        Self.gl11_JOGL11.glTexParameteriv(target, pname, params, offset)
    End Method
    

    Method glTexParameteriv(target:Int, pname:Int, params:IntBuffer)
        Self.gl11_JOGL11.glTexParameteriv(target, pname, params)
    End Method
    

    Method glTexParameterxv(target:Int, pname:Int, params:Int[], offset:Int)
        Self.gl11_JOGL11.glTexParameteriv(target, pname, params, offset)
    End Method
    

    Method glVertexPointer(size:Int, type_:Int, stride:Int, offset:Int)
        Self.gl11_JOGL11.glVertexPointer(size, type_, stride, offset)
    End Method
End Type

Type JOGL11_S
    Global jinst:JOGL11_S

    Function jc:JOGL11_S()
        If jinst = Null Then
            jinst = New JOGL11_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

