# تحليل البيانات باستخدام SQL

مشروع تطبيقي يعرض مهارات الاستعلام عن البيانات وإعداد مؤشرات تشغيلية باستخدام SQL. جميع الأمثلة تعليمية وتفترض جداول تجريبية بأسماء عامة، ولا تحتوي على بيانات حقيقية أو خاصة.

## ما يغطيه المشروع

- ربط الجداول باستخدام `JOIN`
- التجميع باستخدام `GROUP BY`
- التصفية باستخدام `WHERE` و`HAVING`
- حساب مؤشرات مثل عدد الطلبات وإجمالي المبيعات ومتوسط قيمة الطلب
- ترتيب النتائج وإعداد تقارير شهرية

## مثال: ملخص المبيعات الشهري

```sql
SELECT
    DATE_TRUNC('month', order_date) AS sales_month,
    COUNT(*) AS orders_count,
    SUM(total_amount) AS total_sales,
    AVG(total_amount) AS average_order_value
FROM orders
WHERE status = 'completed'
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month;
```

## مثال: أفضل العملاء حسب إجمالي المشتريات

```sql
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS orders_count,
    SUM(o.total_amount) AS total_spent
FROM customers AS c
JOIN orders AS o
    ON o.customer_id = c.customer_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 10;
```

## مثال: فحص جودة البيانات

```sql
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer,
    SUM(CASE WHEN total_amount < 0 THEN 1 ELSE 0 END) AS negative_amounts
FROM orders;
```

## ملاحظات

- قد تختلف دوال التاريخ والحدود بين أنظمة قواعد البيانات.
- تُكيَّف أسماء الجداول والحقول حسب قاعدة البيانات المستخدمة.
