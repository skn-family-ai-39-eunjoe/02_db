### Q1.

재직 중이고 휴대폰 마지막 자리가 2인 직원 중 입사일이 가장 최근인 직원 3명의 사원번호, 직원명, 전화번호, 입사일, 퇴직여부를 출력하세요.

- 참고. 퇴사한 직원은 퇴직여부 컬럼값이 ‘Y’이고, 재직 중인 직원의 퇴직여부 컬럼값은 ‘N’

```sql
답안5줄 선택
정답 알려줘
기록 1

×
-- Q1
SELECT EMP_ID, EMP_NAME, PHONE, HIRE_DATE, ENT_YN
FROM (
    SELECT EMP_ID, EMP_NAME, PHONE, HIRE_DATE, ENT_YN
    FROM EMPLOYEE
    WHERE ENT_YN = 'N'
      AND PHONE LIKE '%2'
    ORDER BY HIRE_DATE DESC
)
WHERE ROWNUM <= 3;

```


### Q2.

재직 중인 ‘대리’들의 직원명, 직급명, 급여, 사원번호, 이메일, 전화번호, 입사일을 출력하세요.

단, 급여를 기준으로 내림차순 출력하세요.

```sql
답안
```-- Q2
SELECT E.EMP_NAME,
       J.JOB_NAME,
       E.SALARY,
       E.EMP_ID,
       E.EMAIL,
       E.PHONE,
       E.HIRE_DATE
FROM EMPLOYEE E
JOIN JOB J ON E.JOB_CODE = J.JOB_CODE
WHERE J.JOB_NAME = '대리'
ORDER BY E.SALARY DESC;


