package com.infinite.jsf.util;

import java.sql.Time;
import java.util.Date;
import javax.faces.component.UIComponent;
import javax.faces.context.FacesContext;
import javax.faces.convert.Converter;
import javax.faces.convert.FacesConverter;

@FacesConverter("timeConverter")
public class TimeConverter implements Converter {

    @Override
    public Object getAsObject(FacesContext context, UIComponent component, String value) {
        try {
            if (value == null || value.isEmpty()) {
                return null;
            }
            // Handle both HH:mm and HH:mm:ss formats
            String timePattern = value.length() > 5 ? "HH:mm:ss" : "HH:mm";
            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat(timePattern);
            Date date = sdf.parse(value);
            return new Time(date.getTime());
        } catch (Exception e) {
            throw new IllegalArgumentException("Invalid time format. Please use HH:mm or HH:mm:ss format.");
        }
    }

    @Override
    public String getAsString(FacesContext context, UIComponent component, Object value) {
        if (value == null) {
            return "";
        }
        try {
            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("HH:mm");
            if (value instanceof Time) {
                return sdf.format((Time) value);
            } else if (value instanceof Date) {
                return sdf.format((Date) value);
            } else {
                throw new IllegalArgumentException("Value must be of type java.sql.Time or java.util.Date");
            }
        } catch (Exception e) {
            throw new IllegalArgumentException("Error converting time: " + e.getMessage());
        }
    }
}